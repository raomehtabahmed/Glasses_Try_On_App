import 'dart:async';

class PrinterService {
  bool _isConnected = false;
  String? _printerName;

  bool get isConnected => _isConnected;
  String? get printerName => _printerName;

  Future<List<PrinterDevice>> scanPrinters() async {
    await Future.delayed(const Duration(seconds: 2));
    return [];
  }

  Future<bool> connectPrinter(PrinterDevice printer) async {
    await Future.delayed(const Duration(seconds: 1));
    _isConnected = true;
    _printerName = printer.name;
    return true;
  }

  Future<void> disconnect() async {
    _isConnected = false;
    _printerName = null;
  }

  Future<bool> printReceipt(ReceiptData receipt) async {
    if (!_isConnected) return false;
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  Future<bool> testPrint() async {
    if (!_isConnected) return false;
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}

class PrinterDevice {
  final String name;
  final String address;

  const PrinterDevice({required this.name, required this.address});
}

class ReceiptData {
  final String shopName;
  final String orderId;
  final String date;
  final List<ReceiptItem> items;
  final double totalAmount;
  final String paymentMethod;
  final String? prescriptionSummary;
  final String? footer;

  const ReceiptData({
    required this.shopName,
    required this.orderId,
    required this.date,
    required this.items,
    required this.totalAmount,
    required this.paymentMethod,
    this.prescriptionSummary,
    this.footer,
  });
}

class ReceiptItem {
  final String productName;
  final String? lensOption;
  final int quantity;
  final double price;

  const ReceiptItem({
    required this.productName,
    this.lensOption,
    required this.quantity,
    required this.price,
  });
}
