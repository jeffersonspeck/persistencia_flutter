import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/pessoa_controller.dart';
import '../models/pessoa.dart';
import 'widgets/pessoa_form.dart';

class PessoasPage extends StatefulWidget {
  const PessoasPage({super.key});

  @override
  State<PessoasPage> createState() => _PessoasPageState();
}

class _PessoasPageState extends State<PessoasPage> {
  final PessoaController _controller = PessoaController();
  int? _editingId;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _controller.loadPessoas();
  }

  void _limparFormulario() {
    setState(() {
      _editingId = null;
    });
    
    // desfoca teclado (especialmente no Web)
    FocusScope.of(context).unfocus();
  }

  void _carregarParaEdicao(Pessoa p) {
    setState(() {
      _editingId = p.id;
    });
  }

  Future<void> _salvar(String nome, int idade) async {
    if (_isSaving) return;
    
    setState(() => _isSaving = true);
    try {
      final pessoa = Pessoa(
        id: _editingId,
        nome: nome,
        idade: idade,
      );
      
      final success = await _controller.savePessoa(pessoa);
      
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_editingId == null 
            ? 'Pessoa adicionada!' 
            : 'Pessoa atualizada!')),
        );
        _limparFormulario();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _apagar(int id) async {
    final success = await _controller.deletePessoa(id);
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pessoa removida.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pessoas (SQLite)'),
        actions: [
          IconButton(
            tooltip: 'Recarregar',
            onPressed: () => _controller.loadPessoas(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Formulário
            Padding(
              padding: const EdgeInsets.all(12),
              child: ListenableBuilder(
                listenable: _controller,
                builder: (context, _) {
                  // Encontrar a pessoa que está sendo editada
                  Pessoa? pessoaEditando;
                  if (_editingId != null) {
                    pessoaEditando = _controller.pessoas.firstWhere(
                      (p) => p.id == _editingId,
                      orElse: () => Pessoa(nome: '', idade: 0),
                    );
                  }
                  
                  return PessoaForm(
                    pessoa: pessoaEditando,
                    isSaving: _isSaving,
                    onSave: _salvar,
                    onCancel: _limparFormulario,
                  );
                },
              ),
            ),
            const Divider(height: 1),
            // Lista
            Expanded(
              child: ListenableBuilder(
                listenable: _controller,
                builder: (context, _) {
                  if (_controller.isLoading) {
                    return const Center(child: Padding(
                      padding: EdgeInsets.all(24),
                      child: CircularProgressIndicator(),
                    ));
                  }
                  
                  if (_controller.error != null) {
                    return Center(child: Text('Erro: ${_controller.error}'));
                  }
                  
                  final pessoas = _controller.pessoas;
                  if (pessoas.isEmpty) {
                    return const Center(child: Text('Nenhuma pessoa cadastrada.'));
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
                          tileColor: Colors.grey.withOpacity(0.06),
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
    );
  }
}