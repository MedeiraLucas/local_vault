import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static const _kToken = 'auth_token';

  final _storage = const FlutterSecureStorage();

  Future<void> salvarToken(String token) async {
    await _storage.write(key: _kToken, value: token);
  }

  Future<String?> lerToken() async {
    return await _storage.read(key: _kToken);
  }

  Future<void> deletarToken() async {
    await _storage.delete(key: _kToken);
  }
}
