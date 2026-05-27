import 'package:flutter/material.dart';
import '../services/settings_service.dart';
import '../services/storage_service.dart';
import 'settings_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final SettingsService settings;
  final VoidCallback onTemaAlterado;

  const HomeScreen({
    super.key,
    required this.settings,
    required this.onTemaAlterado,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _storage = StorageService();
  final _tokenController = TextEditingController();
  String? _tokenExibido;

  @override
  void dispose() {
    _tokenController.dispose();
    super.dispose();
  }

  Future<void> _salvarToken() async {
    if (_tokenController.text.isEmpty) return;
    await _storage.salvarToken(_tokenController.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Token salvo com segurança')),
    );
    _tokenController.clear();
  }

  Future<void> _recuperarToken() async {
    final token = await _storage.lerToken();
    if (!mounted) return;
    setState(() => _tokenExibido = token ?? 'Nenhum token salvo');
  }

  Future<void> _deletarToken() async {
    await _storage.deletarToken();
    if (!mounted) return;
    setState(() => _tokenExibido = null);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Token deletado')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LocalVault')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Navegação para outras telas
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Configurações'),
                  subtitle: const Text('SharedPreferences'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SettingsScreen(
                          settings: widget.settings,
                          onTemaAlterado: widget.onTemaAlterado,
                        ),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Perfil do Usuário'),
                  subtitle: const Text('Hive'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProfileScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Armazenamento seguro
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Armazenamento Seguro',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Text('flutter_secure_storage'),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _tokenController,
                    decoration: const InputDecoration(
                      labelText: 'Token de autenticação',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _salvarToken,
                          icon: const Icon(Icons.save),
                          label: const Text('Salvar'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _recuperarToken,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Ler'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _deletarToken,
                          icon: const Icon(Icons.delete),
                          label: const Text('Excluir'),
                        ),
                      ),
                    ],
                  ),
                  if (_tokenExibido != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Theme.of(context).colorScheme.outline),
                       /*  decorationImage: const DecorationImage(
                          image: AssetImage('assets/images/secure.png'),
                          alignment: Alignment.topRight,
                          scale: 3,
                          opacity: 0.1, */
                        ),
                      ),
                      child: Text('Token: $_tokenExibido'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
