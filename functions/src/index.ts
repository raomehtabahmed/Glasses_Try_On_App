import * as functions from "firebase-functions";
import * as admin from "firebase-admin";

admin.initializeApp();
const db = admin.firestore();

// Verify JazzCash/EasyPaisa payment callback
export const verifyPayment = functions.https.onRequest(async (req, res) => {
  const { transactionId, orderId, status, amount } = req.body;

  try {
    if (!transactionId || !orderId || !status) {
      res.status(400).json({ error: "Missing required fields" });
      return;
    }

    const paymentRef = db.collection("payments").doc(transactionId);
    const paymentDoc = await paymentRef.get();

    if (!paymentDoc.exists) {
      res.status(404).json({ error: "Payment not found" });
      return;
    }

    const paymentData = paymentDoc.data()!;

    await paymentRef.update({
      status: status === "SUCCESS" ? "completed" : "failed",
      transactionId,
      verifiedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    if (status === "SUCCESS") {
      const orderRef = db.collection("orders").doc(orderId);
      const orderDoc = await orderRef.get();

      if (orderDoc.exists) {
        await orderRef.update({
          status: "paid",
          paymentId: transactionId,
          paidAt: admin.firestore.FieldValue.serverTimestamp(),
        });

        const customerId = paymentData.customerId;
        if (customerId) {
          const userDoc = await db.collection("users").doc(customerId).get();
          const fcmToken = userDoc.data()?.fcmToken;

          if (fcmToken) {
            await admin.messaging().send({
              token: fcmToken,
              notification: {
                title: "Payment Confirmed",
                body: `Your payment of Rs. ${amount || paymentData.amount} for order #${orderId} has been confirmed.`,
              },
              data: {
                orderId,
                type: "payment_confirmed",
              },
            });
          }
        }
      }
    }

    res.status(200).json({ success: true });
  } catch (error) {
    functions.logger.error("Payment verification failed", error);
    res.status(500).json({ error: "Internal server error" });
  }
});

// Send push notification when order status changes
export const onOrderStatusChange = functions.firestore
  .document("orders/{orderId}")
  .onUpdate(async (change, context) => {
    const before = change.before.data();
    const after = change.after.data();

    if (before.status !== after.status) {
      const userDoc = await db.collection("users").doc(after.customerId).get();
      const fcmToken = userDoc.data()?.fcmToken;

      if (fcmToken) {
        const statusMessages: Record<string, string> = {
          confirmed: "Your order has been confirmed and is being processed.",
          processing: "Your order is now being prepared.",
          shipped: "Your order has been shipped and is on its way!",
          delivered: "Your order has been delivered. Enjoy your new eyewear!",
          cancelled: "Your order has been cancelled.",
          refunded: "Your order has been refunded.",
        };

        const message = statusMessages[after.status] ||
          `Your order status has been updated to ${after.status}.`;

        await admin.messaging().send({
          token: fcmToken,
          notification: {
            title: "Order Update",
            body: `Order #${context.params.orderId}: ${message}`,
          },
          data: {
            orderId: context.params.orderId,
            type: "order_update",
            newStatus: after.status,
          },
        });
      }
    }
  });

// Create notification when new dispute is raised
export const onDisputeCreated = functions.firestore
  .document("disputes/{disputeId}")
  .onCreate(async (snap, context) => {
    const data = snap.data();

    const adminsSnapshot = await db.collection("users")
      .where("role", "==", "admin")
      .get();

    const tokens: string[] = [];
    adminsSnapshot.forEach((doc) => {
      const fcmToken = doc.data().fcmToken;
      if (fcmToken) tokens.push(fcmToken);
    });

    if (tokens.length > 0) {
      await admin.messaging().sendEachForMulticast({
        tokens,
        notification: {
          title: "New Dispute Raised",
          body: `New dispute for order #${data.orderId} from ${data.customerName}. Reason: ${data.reason}`,
        },
        data: {
          disputeId: context.params.disputeId,
          orderId: data.orderId,
          type: "new_dispute",
        },
      });
    }

    await snap.ref.update({
      status: "open",
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
  });

// Mark order as low stock alert
export const checkLowStock = functions.firestore
  .document("products/{productId}")
  .onUpdate(async (change, context) => {
    const before = change.before.data();
    const after = change.after.data();

    if (
      after.stock.quantity <= after.stock.lowStockThreshold &&
      before.stock.quantity > before.stock.lowStockThreshold
    ) {
      const adminsSnapshot = await db.collection("users")
        .where("role", "==", "admin")
        .get();

      const tokens: string[] = [];
      adminsSnapshot.forEach((doc) => {
        const fcmToken = doc.data().fcmToken;
        if (fcmToken) tokens.push(fcmToken);
      });

      if (tokens.length > 0) {
        await admin.messaging().sendEachForMulticast({
          tokens,
          notification: {
            title: "Low Stock Alert",
            body: `${after.name} is running low (${after.stock.quantity} left). Consider restocking.`,
          },
          data: {
            productId: context.params.productId,
            type: "low_stock",
            currentQuantity: String(after.stock.quantity),
          },
        });
      }

      await db.collection("notifications").add({
        type: "low_stock",
        productId: context.params.productId,
        productName: after.name,
        currentQuantity: after.stock.quantity,
        message: `${after.name} stock is low (${after.stock.quantity} units remaining)`,
        read: false,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }
  });

// Scheduled function to sync order counts daily
export const dailyOrderSync = functions.pubsub
  .schedule("0 0 * * *")
  .timeZone("Asia/Karachi")
  .onRun(async () => {
    const today = new Date();
    today.setHours(0, 0, 0, 0);

    const ordersSnapshot = await db.collection("orders")
      .where("createdAt", ">=", admin.firestore.Timestamp.fromDate(today))
      .get();

    let totalOrders = 0;
    let totalRevenue = 0;
    const statusCounts: Record<string, number> = {};

    ordersSnapshot.forEach((doc) => {
      const orderData = doc.data();
      totalOrders++;
      totalRevenue += orderData.totalAmount || 0;

      const status = orderData.status || "unknown";
      statusCounts[status] = (statusCounts[status] || 0) + 1;
    });

    await db.collection("stats").doc("daily").set({
      date: admin.firestore.Timestamp.fromDate(today),
      totalOrders,
      totalRevenue,
      statusCounts,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    functions.logger.info(
      `Daily sync complete: ${totalOrders} orders, Rs. ${totalRevenue} revenue`
    );
  });

// Handle new user registration - create user document
export const onUserCreated = functions.auth.user().onCreate(async (user) => {
  await db.collection("users").doc(user.uid).set({
    email: user.email || "",
    displayName: user.displayName || "",
    photoURL: user.photoURL || "",
    role: "customer",
    fcmToken: "",
    createdAt: admin.firestore.FieldValue.serverTimestamp(),
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
  });
});

// Cleanup user data on account deletion
export const onUserDeleted = functions.auth.user().onDelete(async (user) => {
  const batch = db.batch();

  const userRef = db.collection("users").doc(user.uid);
  batch.delete(userRef);

  const prescriptionsSnapshot = await db.collection("users")
    .doc(user.uid)
    .collection("prescriptions")
    .get();

  prescriptionsSnapshot.forEach((doc) => {
    batch.delete(doc.ref);
  });

  await batch.commit();
});
