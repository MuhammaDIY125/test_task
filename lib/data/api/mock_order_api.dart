import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

// ============================================================
// Чтобы переключить сценарий — измените значение ниже:
//
//   OrderApiScenario.success  → заказ создан, есть ссылка на оплату
//   OrderApiScenario.error    → сервер вернул ошибку 400
//   OrderApiScenario.timeout  → таймаут запроса (> 10 секунд)
// ============================================================
const OrderApiScenario scenario = OrderApiScenario.success;

/// Доступные сценарии мока.
enum OrderApiScenario { success, error, timeout }

/// Настраивает [DioAdapter] для имитации ответов API.
///
/// Возвращает [Dio] с подключённым адаптером,
/// готовый к использованию в [OrderApi].
Dio createMockDio() {
  final dio = Dio(BaseOptions(baseUrl: 'https://example.com'));
  final adapter = DioAdapter(dio: dio);

  switch (scenario) {
    case OrderApiScenario.success:
      adapter.onPost(
        '/api/orders',
        (server) => server.reply(200, {
          'order_id': 12345,
          'status': 'pending',
          'payment_url': 'https://pay.example.com/order/12345',
        }),
        data: Matchers.any,
      );

    case OrderApiScenario.error:
      adapter.onPost(
        '/api/orders',
        (server) =>
            server.reply(400, {'message': 'Недопустимый идентификатор услуги'}),
        data: Matchers.any,
      );

    case OrderApiScenario.timeout:
      adapter.onPost(
        '/api/orders',
        (server) => server.reply(200, null, delay: const Duration(seconds: 15)),
        data: Matchers.any,
      );
  }

  return dio;
}
