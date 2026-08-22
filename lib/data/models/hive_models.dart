import 'package:hive/hive.dart';

part 'hive_models.g.dart';

@HiveType(typeId: 0)
class HiveCartItem extends HiveObject {
  @HiveField(0)
  String productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  String productImage;

  @HiveField(3)
  String? selectedLensOptionId;

  @HiveField(4)
  String? selectedLensOptionName;

  @HiveField(5)
  double unitPrice;

  @HiveField(6)
  double lensPriceModifier;

  @HiveField(7)
  int quantity;

  @HiveField(8)
  DateTime addedAt;

  HiveCartItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    this.selectedLensOptionId,
    this.selectedLensOptionName,
    required this.unitPrice,
    required this.lensPriceModifier,
    required this.quantity,
    required this.addedAt,
  });

  double get totalPrice => (unitPrice + lensPriceModifier) * quantity;
}

@HiveType(typeId: 1)
class HivePrescription extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String type;

  @HiveField(2)
  String? fileUrl;

  @HiveField(3)
  double? sphereRight;

  @HiveField(4)
  double? sphereLeft;

  @HiveField(5)
  double? cylinderRight;

  @HiveField(6)
  double? cylinderLeft;

  @HiveField(7)
  int? axisRight;

  @HiveField(8)
  int? axisLeft;

  @HiveField(9)
  double? pd;

  @HiveField(10)
  String? notes;

  @HiveField(11)
  DateTime? createdAt;

  HivePrescription({
    required this.id,
    required this.type,
    this.fileUrl,
    this.sphereRight,
    this.sphereLeft,
    this.cylinderRight,
    this.cylinderLeft,
    this.axisRight,
    this.axisLeft,
    this.pd,
    this.notes,
    this.createdAt,
  });
}

@HiveType(typeId: 2)
class HiveSettings extends HiveObject {
  @HiveField(0)
  String language;

  @HiveField(1)
  String themeMode;

  @HiveField(2)
  bool onboardingComplete;

  @HiveField(3)
  String? userId;

  HiveSettings({
    this.language = 'en',
    this.themeMode = 'system',
    this.onboardingComplete = false,
    this.userId,
  });
}

@HiveType(typeId: 3)
class HiveReceiptQueue extends HiveObject {
  @HiveField(0)
  String orderId;

  @HiveField(1)
  String receiptData;

  @HiveField(2)
  DateTime createdAt;

  @HiveField(3)
  bool isPrinted;

  HiveReceiptQueue({
    required this.orderId,
    required this.receiptData,
    required this.createdAt,
    this.isPrinted = false,
  });
}

@HiveType(typeId: 4)
class HiveDraftOrder extends HiveObject {
  @HiveField(0)
  String? customerId;

  @HiveField(1)
  List<String> productIds;

  @HiveField(2)
  String? prescriptionId;

  @HiveField(3)
  String? shippingAddress;

  @HiveField(4)
  String? paymentMethod;

  @HiveField(5)
  double? totalAmount;

  @HiveField(6)
  DateTime createdAt;

  @HiveField(7)
  DateTime updatedAt;

  HiveDraftOrder({
    this.customerId,
    this.productIds = const [],
    this.prescriptionId,
    this.shippingAddress,
    this.paymentMethod,
    this.totalAmount,
    required this.createdAt,
    required this.updatedAt,
  });
}
