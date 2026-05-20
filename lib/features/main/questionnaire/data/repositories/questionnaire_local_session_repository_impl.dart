import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_local_session_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Injectable(as: QuestionnaireLocalSessionRepository)
class QuestionnaireLocalSessionRepositoryImpl
    implements QuestionnaireLocalSessionRepository {
  const QuestionnaireLocalSessionRepositoryImpl({
    required SharedPreferences preferences,
  }) : _preferences = preferences;

  static const _userIdKey = 'questionnaire_user_id';
  static const _externalIdKey = 'questionnaire_external_id';

  final SharedPreferences _preferences;

  @override
  int? getUserId() {
    return _preferences.getInt(_userIdKey);
  }

  @override
  String? getExternalId() {
    return _preferences.getString(_externalIdKey);
  }

  @override
  Future<void> saveSession({
    required int userId,
    required String externalId,
  }) async {
    await _preferences.setInt(_userIdKey, userId);
    await _preferences.setString(_externalIdKey, externalId);
  }

  @override
  Future<void> clearSession() async {
    await _preferences.remove(_userIdKey);
    await _preferences.remove(_externalIdKey);
  }
}
