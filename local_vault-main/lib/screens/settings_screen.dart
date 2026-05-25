import 'package:flutter/material.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatefulWidget {
  final SettingsService settings;
  final VoidCallback onTemaAlterado;

  const SettingsScreen({
    super.key,
    required this.settings,
    required this.onTemaAlterado,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool _darkMode;
  late String _idioma;
  late bool _notificacoes;

  @override
  void initState() {
    super.initState();
    // Carrega preferências persistidas
    _darkMode = widget.settings.darkMode;
    _idioma = widget.settings.idioma;
    _notificacoes = widget.settings.notificacoes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Modo escuro'),
            subtitle: const Text('Alterna entre tema claro e escuro'),
            value: _darkMode,
            onChanged: (v) async {
              setState(() => _darkMode = v);
              await widget.settings.setDarkMode(v);
              widget.onTemaAlterado();
            },
          ),
          ListTile(
            title: const Text('Idioma'),
            subtitle: Text(_idioma),
            trailing: DropdownButton<String>(
              value: _idioma,
              items: const [
                DropdownMenuItem(value: 'Português', child: Text('Português')),
                DropdownMenuItem(value: 'Inglês', child: Text('Inglês')),
              ],
              onChanged: (v) async {
                if (v == null) return;
                setState(() => _idioma = v);
                await widget.settings.setIdioma(v);
              },
            ),
          ),
          SwitchListTile(
            title: const Text('Notificações'),
            subtitle: const Text('Receber notificações do app'),
            value: _notificacoes,
            onChanged: (v) async {
              setState(() => _notificacoes = v);
              await widget.settings.setNotificacoes(v);
            },
          ),
        ],
      ),
    );
  }
}
