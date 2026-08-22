abstract final class ApiEndpoints {
  // Firestore collections
  static const String users = 'users';
  static const String products = 'products';
  static const String orders = 'orders';
  static const String payments = 'payments';
  static const String disputes = 'disputes';
  static const String prescriptions = 'prescriptions';
  static const String banners = 'banners';
  static const String notifications = 'notifications';
  static const String receipts = 'receipts';
  static const String categories = 'categories';
  static const String cart = 'cart';
  static const String reviews = 'reviews';
  static const String settings = 'settings';

  // Storage paths
  static const String productImages = 'products';
  static const String userPrescriptions = 'prescriptions';
  static const String disputeAttachments = 'disputes';
  static const String profileImages = 'profiles';
  static const String bannerImages = 'banners';
  static const String receiptPdf = 'receipts';

  // Cloud Functions
  static const String verifyPayment = 'verifyPayment';
  static const String sendOrderNotification = 'sendOrderNotification';
  static const String generateReceipt = 'generateReceipt';
  static const String createUserRecord = 'createUserRecord';
  static const String processRefund = 'processRefund';
  static const String sendDisputeNotification = 'sendDisputeNotification';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;
}
