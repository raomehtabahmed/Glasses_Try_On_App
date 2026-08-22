import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:eyewear_shop/data/models/order_model.dart';
import 'package:eyewear_shop/data/services/printer_service.dart';

class ReceiptItem {
  final String name;
  final int quantity;
  final double price;

  const ReceiptItem({
    required this.name,
    required this.quantity,
    required this.price,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'quantity': quantity,
        'price': price,
      };

  factory ReceiptItem.fromJson(Map<String, dynamic> json) => ReceiptItem(
        name: json['name'] as String,
        quantity: json['quantity'] as int,
        price: (json['price'] as num).toDouble(),
      );
}

class PrintJob {
  final String orderId;
  final List<ReceiptItem> items;
  final double totalAmount;
  final String? customerName;
  final String? paymentMethod;
  final DateTime createdAt;
  bool printed;

  PrintJob({
    required this.orderId,
    required this.items,
    required this.totalAmount,
    this.customerName,
    this.paymentMethod,
    required this.createdAt,
    this.printed = false,
  });

  Map<String, dynamic> toJson() => {
        'orderId': orderId,
        'items': items.map((item) => item.toJson()).toList(),
        'totalAmount': totalAmount,
        'customerName': customerName,
        'paymentMethod': paymentMethod,
        'createdAt': createdAt.toIso8601String(),
        'printed': printed,
      };

  factory PrintJob.fromJson(Map<String, dynamic> json) => PrintJob(
        orderId: json['orderId'] as String,
        items: (json['items'] as List)
            .map((item) => ReceiptItem.fromJson(item as Map<String, dynamic>))
            .toList(),
        totalAmount: (json['totalAmount'] as num).toDouble(),
        customerName: json['customerName'] as String?,
        paymentMethod: json['paymentMethod'] as String?,
        createdAt: DateTime.parse(json['createdAt'] as String),
        printed: json['printed'] as bool? ?? false,
      );
}

class PrinterRepository {
  static const String _boxName = 'print_queue';
  static const String _printerAddressKey = 'connected_printer_address';
  late Box<String> _box;
  final PrinterService _printerService = PrinterService();

  bool get isConnected => _printerService.isConnected;

  Future<void> init() async {
    _box = await Hive.openBox<String>(_boxName);
  }

  Future<void> connect({String? macAddress}) async {
    final address = macAddress ?? _box.get(_printerAddressKey);
    if (address == null) {
      throw Exception('No printer address found');
    }
    await _printerService.connectBluetooth(address);
    await _box.put(_printerAddressKey, address);
  }

  Future<void> disconnect() async {
    await _printerService.disconnect();
  }

  Future<void> printReceipt({required OrderModel order}) async {
    final items = order.items
        .map((item) =>
            '${item.productName} x${item.qty} - PKR ${item.price.toStringAsFixed(0)}')
        .toList();

    await _printerService.printReceipt(
      items: items,
      totalAmount: order.totalAmount,
      orderId: order.id,
      dateTime: order.createdAt ?? DateTime.now(),
      customerName: order.customerName,
      shopName: 'Eyewear Shop',
    );

    await saveReceiptToQueue(PrintJob(
      orderId: order.id,
      items: order.items
          .map((item) => ReceiptItem(
                name: item.productName,
                quantity: item.qty,
                price: item.price,
              ))
          .toList(),
      totalAmount: order.totalAmount,
      customerName: order.customerName,
      createdAt: order.createdAt ?? DateTime.now(),
      printed: true,
    ));
  }

  Future<void> saveReceiptToQueue(PrintJob job) async {
    try {
      final jsonStr = jsonEncode(job.toJson());
      await _box.put(job.orderId, jsonStr);
    } catch (e) {
      throw Exception('Failed to save receipt to queue: $e');
    }
  }

  Future<List<PrintJob>> getReceiptQueue() async {
    try {
      final jobs = <PrintJob>[];
      for (final key in _box.keys) {
        if (key == _printerAddressKey) continue;
        final json = _box.get(key);
        if (json != null) {
          final map = jsonDecode(json) as Map<String, dynamic>;
          jobs.add(PrintJob.fromJson(map));
        }
      }
      jobs.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      return jobs;
    } catch (e) {
      throw Exception('Failed to get receipt queue: $e');
    }
  }

  Future<void> markReceiptPrinted(String orderId) async {
    try {
      final json = _box.get(orderId);
      if (json != null) {
        final map = jsonDecode(json) as Map<String, dynamic>;
        final job = PrintJob.fromJson(map);
        job.printed = true;
        await _box.put(orderId, jsonEncode(job.toJson()));
      }
    } catch (e) {
      throw Exception('Failed to mark receipt as printed: $e');
    }
  }

  Future<void> clearPrintQueue() async {
    try {
      final printerAddress = _box.get(_printerAddressKey);
      await _box.clear();
      if (printerAddress != null) {
        await _box.put(_printerAddressKey, printerAddress);
      }
    } catch (e) {
      throw Exception('Failed to clear print queue: $e');
    }
  }
}
