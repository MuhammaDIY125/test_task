/// Исключение для ошибок API.
///
/// Оборачивает все сетевые ошибки в единый тип,
/// чтобы верхние слои работали только с [ApiException].
class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => 'ApiException: $message';
}
