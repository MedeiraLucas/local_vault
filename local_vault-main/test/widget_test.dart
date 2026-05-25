import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:local_vault/main.dart';
import 'package:local_vault/services/settings_service.dart';
import 'package:local_vault/models/user_profile.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await Hive.initFlutter();
    Hive.registerAdapter(UserProfileAdapter());
    await Hive.openBox<UserProfile>('profile');
  });

  testWidgets('LocalVault smoke test', (WidgetTester tester) async {
    final settings = SettingsService();
    await settings.init();
    await tester.pumpWidget(MyApp(settings: settings));

    expect(find.text('LocalVault'), findsOneWidget);
    expect(find.text('Configurações'), findsOneWidget);
    expect(find.text('Perfil do Usuário'), findsOneWidget);
  });
}
