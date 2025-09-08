import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/pessoa.dart';
import '../providers/pessoa_provider.dart';
import '../../core/di/dependency_injection.dart';

/// Página principal para gerenciar pessoas
class PessoasPage extends StatefulWidget {
  const PessoasPage({super.key});

  @override
  State<PessoasPage> createState() => _PessoasPageState();
}

class _PessoasPageState extends State<PessoasPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _idadeCtrl = TextEditingController();


  int? _editingId; // se != null, estamos editando
  late PessoaProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = getIt<PessoaProvider>();
    _provider.carregarPessoas();
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _idadeCtrl.dispose();
    super.dispose();
  }

  void _limparFormulario() {
    _formKey.currentState?.reset();
    _nomeCtrl.clear();
    _idadeCtrl.clear();
    _editingId = null;

    FocusScope.of(context).unfocus();
    setState(() {});
  }

  Future<void> _salvar() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final nome = _nomeCtrl.text.trim();
    final idade = int.parse(_idadeCtrl.text.trim());

    bool success = false;
    if (_editingId == null) {
      success = await _provider.adicionarPessoa(
        Pessoa(nome: nome, idade: idade),
      );
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pessoa adicionada!')),
        );
      }
    } else {
      success = await _provider.atualizarPessoa(
        Pessoa(id: _editingId, nome: nome, idade: idade),
      );
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pessoa atualizada!')),
        );
      }
    }

    if (success) {
      _limparFormulario();
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: ${_provider.error}')),
      );
    }
  }

  Future<void> _apagar(int id) async {
    final success = await _provider.removerPessoa(id);
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pessoa removida.')),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: ${_provider.error}')),
      );
    }
  }

  void _carregarParaEdicao(Pessoa p) {
    setState(() {
      _editingId = p.id;
      _nomeCtrl.text = p.nome;
      _idadeCtrl.text = p.idade.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = _editingId != null;

    return ChangeNotifierProvider<PessoaProvider>.value(
      value: _provider,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pessoas (SQLite)'),
          actions: [
            IconButton(
              tooltip: 'Recarregar',
              onPressed: _provider.carregarPessoas,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nomeCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nome',
                          border: OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.next,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Informe o nome';
                          }
                          if (v.trim().length < 2) {
                            return 'Nome muito curto';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _idadeCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Idade',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Informe a idade';
                          }
                          final n = int.tryParse(v.trim());
                          if (n == null || n < 0 || n > 150) {
                            return 'Idade inválida';
                          }
                          return null;
                        },
                        onFieldSubmitted: (_) => _salvar(),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Consumer<PessoaProvider>(
                              builder: (context, provider, child) {
                                return ElevatedButton.icon(
                                  onPressed: provider.isLoading ? null : _salvar,
                                  icon: provider.isLoading
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Icon(isEditing ? Icons.save : Icons.add),
                                  label: Text(
                                    isEditing ? 'Salvar alterações' : 'Adicionar',
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          if (isEditing)
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: _limparFormulario,
                                icon: const Icon(Icons.close),
                                label: const Text('Cancelar edição'),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: Consumer<PessoaProvider>(
                  builder: (context, provider, child) {
                    if (provider.isLoading && provider.pessoas.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    if (provider.error != null && provider.pessoas.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Erro: ${provider.error}'),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: provider.carregarPessoas,
                              child: const Text('Tentar novamente'),
                            ),
                          ],
                        ),
                      );
                    }

                    final pessoas = provider.pessoas;
                    if (pessoas.isEmpty) {
                      return const Center(
                        child: Text('Nenhuma pessoa cadastrada.'),
                      );
                    }

                    return ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: pessoas.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final p = pessoas[index];
                        return Dismissible(
                          key: ValueKey(p.id ?? '${p.nome}-${p.idade}-$index'),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            color: Colors.red,
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          confirmDismiss: (_) async {
                            return await showDialog<bool>(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: const Text('Remover registro'),
                                    content: Text('Deseja remover ${p.nome}?'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(ctx, false),
                                        child: const Text('Cancelar'),
                                      ),
                                      TextButton(
                                        onPressed: () => Navigator.pop(ctx, true),
                                        child: const Text('Remover'),
                                      ),
                                    ],
                                  ),
                                ) ??
                                false;
                          },
                          onDismissed: (_) => _apagar(p.id!),
                          child: ListTile(
                            tileColor: Colors.grey.withValues(alpha: 0.06),
                            title: Text('${p.nome} (${p.idade})'),
                            subtitle: Text('ID: ${p.id ?? '-'}'),
                            onTap: () => _carregarParaEdicao(p),
                            trailing: IconButton(
                              tooltip: 'Editar',
                              icon: const Icon(Icons.edit),
                              onPressed: () => _carregarParaEdicao(p),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
