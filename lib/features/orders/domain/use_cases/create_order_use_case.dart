import '../entities/order_entity.dart';
import '../entities/order_receipt_entity.dart';
import '../repositories/orders_repository.dart';

class CreateOrderUseCase {
  final OrdersRepository repository;

  CreateOrderUseCase(this.repository);

  Future<OrderReceiptEntity> call(OrderEntity order) {
    return repository.createOrder(order);
  }
}
