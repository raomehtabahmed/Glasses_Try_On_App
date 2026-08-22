import 'package:flutter/material.dart';

enum OrderStatusType {
  pending,
  active,
  processing,
  shipped,
  completed,
  returnRequested,
  returned,
  cancelled,
}

class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({super.key, required this.status});

  final String status;

  OrderStatusType get _statusType {
    switch (status.toLowerCase()) {
      case 'pending':
        return OrderStatusType.pending;
      case 'active':
        return OrderStatusType.active;
      case 'processing':
        return OrderStatusType.processing;
      case 'shipped':
        return OrderStatusType.shipped;
      case 'completed':
        return OrderStatusType.completed;
      case 'return_requested':
        return OrderStatusType.returnRequested;
      case 'returned':
        return OrderStatusType.returned;
      case 'cancelled':
        return OrderStatusType.cancelled;
      default:
        return OrderStatusType.pending;
    }
  }

  Color get _backgroundColor {
    switch (_statusType) {
      case OrderStatusType.pending:
        return Colors.orange;
      case OrderStatusType.active:
        return Colors.blue;
      case OrderStatusType.processing:
        return Colors.purple;
      case OrderStatusType.shipped:
        return Colors.indigo;
      case OrderStatusType.completed:
        return Colors.green;
      case OrderStatusType.returnRequested:
        return Colors.amber;
      case OrderStatusType.returned:
        return Colors.red;
      case OrderStatusType.cancelled:
        return Colors.grey;
    }
  }

  Color get _textColor {
    switch (_statusType) {
      case OrderStatusType.returnRequested:
        return Colors.black87;
      default:
        return Colors.white;
    }
  }

  String get _displayLabel {
    switch (_statusType) {
      case OrderStatusType.pending:
        return 'Pending';
      case OrderStatusType.active:
        return 'Active';
      case OrderStatusType.processing:
        return 'Processing';
      case OrderStatusType.shipped:
        return 'Shipped';
      case OrderStatusType.completed:
        return 'Completed';
      case OrderStatusType.returnRequested:
        return 'Return Requested';
      case OrderStatusType.returned:
        return 'Returned';
      case OrderStatusType.cancelled:
        return 'Cancelled';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _displayLabel,
        style: TextStyle(
          color: _textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}