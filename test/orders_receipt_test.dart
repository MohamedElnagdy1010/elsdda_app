import 'package:flutter_test/flutter_test.dart';
import 'package:sufra_app/features/orders/data/models/order_receipt_model.dart';
import 'package:sufra_app/features/orders/domain/entities/order_entity.dart';
import 'package:sufra_app/features/orders/domain/entities/order_receipt_entity.dart';
import 'package:sufra_app/features/orders/domain/repositories/orders_repository.dart';
import 'package:sufra_app/features/orders/domain/use_cases/create_order_use_case.dart';
import 'package:sufra_app/features/orders/domain/use_cases/get_user_orders_use_case.dart';
import 'package:sufra_app/features/orders/presentation/cubit/orders/orders_cubit.dart';
import 'package:sufra_app/features/orders/presentation/cubit/orders/orders_state.dart';

class _FakeOrdersRepository implements OrdersRepository {
  @override
  Future<OrderReceiptEntity> createOrder(OrderEntity order) async {
    return const OrderReceiptEntity(
      id: 'server-order-id',
      subtotal: 35.5,
      deliveryFee: 10,
      total: 45.5,
      status: 'pending',
      branchId: 'branch-1',
    );
  }

  @override
  Future<List<OrderEntity>> getUserOrders(String userId) async => [];
}

void main() {
  test('Receipt parses trusted server ID and amounts', () {
    final receipt = OrderReceiptModel.fromResponse({
      'orderId': 'server-order-id',
      'subtotal': 35.5,
      'deliveryFee': 10,
      'total': 45.5,
      'status': 'pending',
      'branchId': 'branch-1',
    });

    expect(receipt.id, 'server-order-id');
    expect(receipt.subtotal, 35.5);
    expect(receipt.deliveryFee, 10.0);
    expect(receipt.total, 45.5);
    expect(receipt.status, 'pending');
    expect(receipt.branchId, 'branch-1');
  });

  test('Malformed receipt is rejected instead of using local values', () {
    expect(
      () => OrderReceiptModel.fromResponse({'orderId': 'server-order-id'}),
      throwsA(isA<FormatException>()),
    );
  });

  test('OrdersCubit emits the server receipt instead of local order', () async {
    final repository = _FakeOrdersRepository();
    final cubit = OrdersCubit(
      createOrderUseCase: CreateOrderUseCase(repository),
      getUserOrdersUseCase: GetUserOrdersUseCase(repository),
    );
    addTearDown(cubit.close);

    final localOrder = OrderEntity(
      id: 'local-temp-id',
      userId: 'customer-1',
      items: const [],
      subtotal: 20,
      deliveryFee: 10,
      total: 30,
      address: 'Test address',
      paymentMethod: 'cash',
      status: 'pending',
      createdAt: DateTime(2026, 12, 31),
      branchId: 'branch-1',
    );

    await cubit.createOrder(localOrder);

    expect(cubit.state, isA<OrderCreatedSuccess>());
    final receipt = (cubit.state as OrderCreatedSuccess).order;
    expect(receipt.id, 'server-order-id');
    expect(receipt.total, 45.5);
    expect(receipt.id, isNot(localOrder.id));
    expect(receipt.total, isNot(localOrder.total));
  });
}
