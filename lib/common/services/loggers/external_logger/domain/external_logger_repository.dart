abstract interface class ExternalLoggerRepository {
  Future<void> logException(
    Exception exception,
    StackTrace stackTrace, {
    String? methodName,
    List<Map<String, dynamic>>? details,
  });

  Future<void> logMessage(
    String message, {
    String? methodName,
    List<Map<String, dynamic>>? details,
  });
}
