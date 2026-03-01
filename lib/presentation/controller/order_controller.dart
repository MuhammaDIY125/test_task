import 'package:flutter/foundation.dart';

import 'package:test_task/core/exceptions/api_exception.dart';
import 'package:test_task/data/api/order_api.dart';
import 'package:test_task/data/models/order.dart';

/// Возможные состояния экрана заказа.
enum OrderState { initial, loading, success, error }

/// Контроллер для управления процессом создания заказа.
class OrderController extends ChangeNotifier {
  final OrderApi _orderApi;

  OrderState _state = OrderState.initial;
  Order? order;
  String? errorMessage;

  OrderController({required OrderApi orderApi}) : _orderApi = orderApi;

  OrderState get state => _state;

  /// Отправляет запрос на создание заказа.
  Future<void> submitOrder(int userId, int serviceId) async {
    _state = OrderState.loading;
    notifyListeners();

    try {
      order = await _orderApi.createOrder(userId, serviceId);
      _state = OrderState.success;
    } on ApiException catch (e) {
      errorMessage = e.message;
      _state = OrderState.error;
    }

    notifyListeners();
  }
}
