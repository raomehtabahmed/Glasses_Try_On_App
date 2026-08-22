// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_models.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiveCartItemAdapter extends TypeAdapter<HiveCartItem> {
  @override
  final int typeId = 0;

  @override
  HiveCartItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveCartItem(
      productId: fields[0] as String,
      productName: fields[1] as String,
      productImage: fields[2] as String,
      selectedLensOptionId: fields[3] as String?,
      selectedLensOptionName: fields[4] as String?,
      unitPrice: fields[5] as double,
      lensPriceModifier: fields[6] as double,
      quantity: fields[7] as int,
      addedAt: fields[8] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, HiveCartItem obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.productId)
      ..writeByte(1)
      ..write(obj.productName)
      ..writeByte(2)
      ..write(obj.productImage)
      ..writeByte(3)
      ..write(obj.selectedLensOptionId)
      ..writeByte(4)
      ..write(obj.selectedLensOptionName)
      ..writeByte(5)
      ..write(obj.unitPrice)
      ..writeByte(6)
      ..write(obj.lensPriceModifier)
      ..writeByte(7)
      ..write(obj.quantity)
      ..writeByte(8)
      ..write(obj.addedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveCartItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class HivePrescriptionAdapter extends TypeAdapter<HivePrescription> {
  @override
  final int typeId = 1;

  @override
  HivePrescription read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HivePrescription(
      id: fields[0] as String,
      type: fields[1] as String,
      fileUrl: fields[2] as String?,
      sphereRight: fields[3] as double?,
      sphereLeft: fields[4] as double?,
      cylinderRight: fields[5] as double?,
      cylinderLeft: fields[6] as double?,
      axisRight: fields[7] as int?,
      axisLeft: fields[8] as int?,
      pd: fields[9] as double?,
      notes: fields[10] as String?,
      createdAt: fields[11] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, HivePrescription obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.type)
      ..writeByte(2)
      ..write(obj.fileUrl)
      ..writeByte(3)
      ..write(obj.sphereRight)
      ..writeByte(4)
      ..write(obj.sphereLeft)
      ..writeByte(5)
      ..write(obj.cylinderRight)
      ..writeByte(6)
      ..write(obj.cylinderLeft)
      ..writeByte(7)
      ..write(obj.axisRight)
      ..writeByte(8)
      ..write(obj.axisLeft)
      ..writeByte(9)
      ..write(obj.pd)
      ..writeByte(10)
      ..write(obj.notes)
      ..writeByte(11)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HivePrescriptionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class HiveSettingsAdapter extends TypeAdapter<HiveSettings> {
  @override
  final int typeId = 2;

  @override
  HiveSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveSettings(
      language: fields[0] as String,
      themeMode: fields[1] as String,
      onboardingComplete: fields[2] as bool,
      userId: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, HiveSettings obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.language)
      ..writeByte(1)
      ..write(obj.themeMode)
      ..writeByte(2)
      ..write(obj.onboardingComplete)
      ..writeByte(3)
      ..write(obj.userId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class HiveReceiptQueueAdapter extends TypeAdapter<HiveReceiptQueue> {
  @override
  final int typeId = 3;

  @override
  HiveReceiptQueue read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveReceiptQueue(
      orderId: fields[0] as String,
      receiptData: fields[1] as String,
      createdAt: fields[2] as DateTime,
      isPrinted: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, HiveReceiptQueue obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.orderId)
      ..writeByte(1)
      ..write(obj.receiptData)
      ..writeByte(2)
      ..write(obj.createdAt)
      ..writeByte(3)
      ..write(obj.isPrinted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveReceiptQueueAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class HiveDraftOrderAdapter extends TypeAdapter<HiveDraftOrder> {
  @override
  final int typeId = 4;

  @override
  HiveDraftOrder read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveDraftOrder(
      customerId: fields[0] as String?,
      productIds: (fields[1] as List).cast<String>(),
      prescriptionId: fields[2] as String?,
      shippingAddress: fields[3] as String?,
      paymentMethod: fields[4] as String?,
      totalAmount: fields[5] as double?,
      createdAt: fields[6] as DateTime,
      updatedAt: fields[7] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, HiveDraftOrder obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.customerId)
      ..writeByte(1)
      ..write(obj.productIds)
      ..writeByte(2)
      ..write(obj.prescriptionId)
      ..writeByte(3)
      ..write(obj.shippingAddress)
      ..writeByte(4)
      ..write(obj.paymentMethod)
      ..writeByte(5)
      ..write(obj.totalAmount)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveDraftOrderAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
