// import 'package:dio/dio.dart';
import 'package:test_task/data/api/mock_order_api.dart';
import 'package:flutter/material.dart';

import 'package:test_task/data/api/order_api.dart';
import 'package:test_task/presentation/controller/order_controller.dart';
import 'package:test_task/presentation/screens/order_screen.dart';

void main() {
  // final dio = Dio(BaseOptions(baseUrl: 'https://example.com'));

  // Для тестирования результатов я использую мок.

  // Чтобы сменить сценарий, откройте mock_order_api.dart
  // и измените значение константы `scenario`.
  final dio = createMockDio();
  final orderApi = OrderApi(dio: dio);

  runApp(MyApp(orderApi: orderApi));
}

class MyApp extends StatelessWidget {
  final OrderApi orderApi;

  const MyApp({super.key, required this.orderApi});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test App',
      debugShowCheckedModeBanner: false,
      home: OrderScreen(controller: OrderController(orderApi: orderApi)),
    );
  }
}
