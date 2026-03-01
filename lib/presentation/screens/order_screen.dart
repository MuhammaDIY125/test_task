import 'package:flutter/material.dart';

import 'package:test_task/presentation/controller/order_controller.dart';

/// Экран создания заказа.
class OrderScreen extends StatelessWidget {
  final OrderController controller;

  const OrderScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Создание заказа')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final state = controller.state;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Кнопка создания заказа
                FilledButton(
                  onPressed: state == OrderState.loading
                      ? null
                      : () => controller.submitOrder(1, 42),
                  child: state == OrderState.loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Создать заказ'),
                ),

                const SizedBox(height: 24),

                // Ошибка
                if (state == OrderState.error)
                  Text(
                    controller.errorMessage ?? 'Неизвестная ошибка',
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),

                // Успех — показываем ссылку на оплату
                if (state == OrderState.success) ...[
                  Text(
                    'Заказ #${controller.order!.orderId} создан (${controller.order!.status})',
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    controller.order!.paymentUrl ??
                        'Ссылка на оплату пока отсутствует',
                    style: TextStyle(
                      color: controller.order!.paymentUrl != null
                          ? Colors.blue
                          : Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
