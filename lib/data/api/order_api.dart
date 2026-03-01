import 'package:dio/dio.dart';

import 'package:test_task/core/exceptions/api_exception.dart';
import 'package:test_task/data/models/order.dart';

/// Класс для работы с API заказов.
class OrderApi {
  final Dio _dio;

  OrderApi({required Dio dio}) : _dio = dio;

  /// Создаёт заказ и возвращает модель [Order].
  ///
  /// Все ошибки оборачиваются в [ApiException],
  /// чтобы наружу не утекали детали реализации.
  Future<Order> createOrder(int userId, int serviceId) async {
    try {
      final response = await _dio.post(
        '/api/orders',
        data: {'userId': userId, 'serviceId': serviceId},
        options: Options(
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      return Order.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        throw const ApiException('Нет подключения к интернету');
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw const ApiException('Превышено время ожидания');
      }

      // Ошибка от сервера (400+)
      if (e.response != null) {
        final data = e.response?.data;
        if (data is Map<String, dynamic> && data.containsKey('message')) {
          throw ApiException(data['message'] as String);
        }
      }

      throw const ApiException('Произошла непредвиденная ошибка');
    } catch (e) {
      throw const ApiException('Произошла непредвиденная ошибка');
    }
  }
}
