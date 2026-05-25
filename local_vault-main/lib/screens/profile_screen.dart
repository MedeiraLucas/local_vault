import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/user_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _box = Hive.box<UserProfile>('profile');

  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _pontuacaoController = TextEditingController();

  UserProfile? _perfil;

  @override
  void initState() {
    super.initState();
    _carregarPerfil();
  }

  void _carregarPerfil() {
    final perfil = _box.get('current');
    if (perfil != null) {
      setState(() {
        _perfil = perfil;
        _nomeController.text = perfil.nome;
        _emailController.text = perfil.email;
        _pontuacaoController.text = perfil.pontuacao.toString();
      });
    }
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _pontuacaoController.dispose();
    super.dispose();
  }

  Future<void> _salvarPerfil() async {
    if (_nomeController.text.isEmpty || _emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha nome e email')),
      );
      return;
    }

    final perfil = UserProfile(
      nome: _nomeController.text,
      email: _emailController.text,
      dataCadastro: _perfil?.dataCadastro ?? DateTime.now(),
      pontuacao: int.tryParse(_pontuacaoController.text) ?? 0,
    );

    await _box.put('current', perfil);
    if (!mounted) return;
    setState(() => _perfil = perfil);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Perfil salvo')),
    );
  }

  Future<void> _limparPerfil() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Direito ao esquecimento'),
        content: const Text(
          'Tem certeza que deseja excluir todos os dados do seu perfil? '
          'Esta ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    await _box.delete('current');
    if (!mounted) return;
    setState(() {
      _perfil = null;
      _nomeController.clear();
      _emailController.clear();
      _pontuacaoController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Dados do perfil excluídos')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil do Usuário')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nomeController,
            decoration: const InputDecoration(
              labelText: 'Nome',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _pontuacaoController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Pontuação',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _salvarPerfil,
            icon: const Icon(Icons.save),
            label: const Text('Salvar Perfil'),
          ),
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            onPressed: _limparPerfil,
            icon: const Icon(Icons.delete_forever),
            label: const Text('Limpar Dados (LGPD)'),
          ),
          if (_perfil != null) ...[
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Perfil Salvo',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Nome: ${_perfil!.nome}'),
                    Text('Email: ${_perfil!.email}'),
                    Text(
                      'Cadastro: ${_perfil!.dataCadastro.day}/${_perfil!.dataCadastro.month}/${_perfil!.dataCadastro.year}',
                    ),
                    Text('Pontuação: ${_perfil!.pontuacao}'),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
