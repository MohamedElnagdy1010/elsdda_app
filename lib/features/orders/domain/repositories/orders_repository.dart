import '../entities/order_entity.dart';
import '../entities/order_receipt_entity.dart';

abstract class OrdersRepository {
  Future<OrderReceiptEntity> createOrder(OrderEntity order);

  Future<List<OrderEntity>> getUserOrders(String userId);
}
