import '../../domain/entities/order_receipt_entity.dart';

class OrderReceiptModel extends OrderReceiptEntity {
  const OrderReceiptModel({
    required super.id,
    required super.subtotal,
    required super.deliveryFee,
    required super.total,
    required super.status,
    required super.branchId,
  });

  factory OrderReceiptModel.fromResponse(Object? response) {
    if (response is! Map) {
      throw const FormatException('Invalid order receipt');
    }

    final data = Map<String, dynamic>.from(response);
    return OrderReceiptModel(
      id: _requiredString(data['orderId'], 'orderId'),
      subtotal: _amount(data['subtotal'], 'subtotal'),
      deliveryFee: _amount(data['deliveryFee'], 'deliveryFee'),
      total: _amount(data['total'], 'total'),
      status: _requiredString(data['status'], 'status'),
      branchId: _requiredString(data['branchId'], 'branchId'),
    );
  }

  static String _requiredString(Object? value, String field) {
    if (value is! String || value.trim().isEmpty) {
      throw FormatException('Invalid receipt field: $field');
    }
    return value;
  }

  static double _amount(Object? value, String field) {
    if (value is! num || !value.isFinite || value < 0) {
      throw FormatException('Invalid receipt amount: $field');
    }
    return value.toDouble();
  }
}
