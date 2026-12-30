import 'package:equatable/equatable.dart';

class OrderReceiptEntity extends Equatable {
  final String id;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final String status;
  final String branchId;

  const OrderReceiptEntity({
    required this.id,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.status,
    required this.branchId,
  });

  @override
  List<Object?> get props => [
    id,
    subtotal,
    deliveryFee,
    total,
    status,
    branchId,
  ];
}
