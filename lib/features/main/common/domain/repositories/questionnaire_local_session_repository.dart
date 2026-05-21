abstract interface class QuestionnaireLocalSessionRepository {
  int? getUserId();

  String? getExternalId();

  Future<void> saveSession({required int userId, required String externalId});

  Future<void> clearSession();
}
