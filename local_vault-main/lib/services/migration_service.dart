import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';
import '../models/user_profile.dart';

class MigrationService {
  static const currentVersion = 2;
  static const _kAppVersion = 'app_version';

  Future<void> migrate() async {
    final prefs = await SharedPreferences.getInstance();
    final version = prefs.getInt(_kAppVersion) ?? 1;

    if (version < 2) {
      await _migrateV1toV2(prefs);
      await prefs.setInt(_kAppVersion, 2);
    }
  }

  // V1: dados de perfil salvos em chaves antigas no SharedPreferences
  // V2: dados migrados para a box Hive 'profile'
  Future<void> _migrateV1toV2(SharedPreferences prefs) async {
    final nomeAntigo = prefs.getString('user_name');
    final emailAntigo = prefs.getString('user_email');

    if (nomeAntigo != null && emailAntigo != null) {
      final box = Hive.box<UserProfile>('profile');
      await box.put(
        'current',
        UserProfile(
          nome: nomeAntigo,
          email: emailAntigo,
          dataCadastro: DateTime.now(),
          pontuacao: 0,
        ),
      );

      await prefs.remove('user_name');
      await prefs.remove('user_email');
    }
  }
}
