// lib/ui/pessoas_page.dart

import 'package:flutter/material.dart';

import 'package:exemplo/domain/pessoa.dart';
import 'package:exemplo/ui/store/pessoa_store.dart';
import 'package:exemplo/domain/result.dart';

class PessoasPage extends StatefulWidget {
  final PessoaStore store;

  const PessoasPage({
    super.key,
    required this.store,
  });

  @override
  State<PessoasPage> createState() => _PessoasPageState();
}

class _PessoasPageState extends State<PessoasPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _idadeCtrl = TextEditingController();

  int? _editingId;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    widget.store.loadPessoas();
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

  Future<void> _refresh() async {
    await widget.store.loadPessoas();
  }

  Future<void> _salvar() async {
    if (_isSaving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);
    try {
      final nome = _nomeCtrl.text.trim();
      final idade = int.parse(_idadeCtrl.text.trim());

      final result = _editingId == null
          ? await widget.store.repository.insert(Pessoa(nome: nome, idade: idade))
          : await widget.store.repository.update(Pessoa(id: _editingId, nome: nome, idade: idade));

      if (!mounted) return;

      if (result is Success<int>) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Salvo com sucesso!')),
        );
      } else if (result is Failure<int>) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar: ${result.exception}')),
        );
      }


      _limparFormulario();
      _refresh();
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _apagar(int id) async {
    final result = await widget.store.repository.delete(id);
    if (!mounted) return;

    if (result is Success<int>) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Salvo com sucesso!')),
      );
    } else if (result is Failure<int>) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao salvar: ${result.exception}')),
      );
    }

    await _refresh();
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pessoas (SQLite)'),
        actions: [
          IconButton(
            tooltip: 'Recarregar',
            onPressed: _refresh,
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
                      onFieldSubmitted: (_) {
                        if (!_isSaving) _salvar();
                      },
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _isSaving ? null : _salvar,
                            icon: _isSaving
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  )
                                : Icon(isEditing ? Icons.save : Icons.add),
                            label: Text(isEditing ? 'Salvar alterações' : 'Adicionar'),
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
              // Usando um ValueListenableBuilder para reagir a mudanças no store
              child: ValueListenableBuilder<List<Pessoa>>(
                valueListenable: widget.store.pessoas,
                builder: (context, pessoas, child) {
                  // Você também pode usar outro ValueListenableBuilder para o estado de carregamento
                  if (widget.store.isLoading.value) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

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
                        onDismissed: (_) async {
                          await _apagar(p.id!);
                          await widget.store.loadPessoas();
                        },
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
    );
  }
}