import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const _kDarkMode = 'darkMode';
  static const _kIdioma = 'idioma';
  static const _kNotificacoes = 'notificacoes';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Dark mode
  bool get darkMode => _prefs.getBool(_kDarkMode) ?? false;
  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool(_kDarkMode, value);
  }

  // Idioma
  String get idioma => _prefs.getString(_kIdioma) ?? 'Português';
  Future<void> setIdioma(String value) async {
    await _prefs.setString(_kIdioma, value);
  }

  // Notificações
  bool get notificacoes => _prefs.getBool(_kNotificacoes) ?? true;
  Future<void> setNotificacoes(bool value) async {
    await _prefs.setBool(_kNotificacoes, value);
  }
}
