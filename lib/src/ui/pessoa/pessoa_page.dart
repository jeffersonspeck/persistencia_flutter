import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/di.dart';
import '../../domain/pessoa.dart';
import 'pessoa_store.dart';

class PessoaPage extends StatefulWidget {
  const PessoaPage({super.key});
  @override
  State<PessoaPage> createState() => _PessoaPageState();
}

class _PessoaPageState extends State<PessoaPage> {
  @override
  void initState() {
    super.initState();
    // carregamento inicial após primeira frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PessoaStore>().carregar();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => sl<PessoaStore>(),
      child: Consumer<PessoaStore>(
        builder: (context, store, _) {
          return Scaffold(
            appBar: AppBar(title: const Text('Pessoas')),
            body: switch ((store.loading, store.error)) {
              (true, _) => const Center(child: CircularProgressIndicator()),
              (_, String e) when e != null => Center(child: Text('Erro: ' + e)),
              _ => ListView.builder(
                itemCount: store.pessoas.length,
                itemBuilder: (_, i) {
                  final p = store.pessoas[i];
                  return ListTile(
                    title: Text(p.nome),
                    subtitle: Text('Idade: ' + p.idade.toString()),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => store.remover(p.id!),
                    ),
                    onTap: () => _showForm(context, store, pessoa: p),
                  );
                },
              )
            },
            floatingActionButton: FloatingActionButton(
              onPressed: () => _showForm(context, store),
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }

  Future<void> _showForm(BuildContext context, PessoaStore store, {Pessoa? pessoa}) async {
    final nomeCtrl = TextEditingController(text: pessoa?.nome);
    final idadeCtrl = TextEditingController(text: pessoa?.idade.toString());
    final res = await showDialog<Pessoa>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(pessoa == null ? 'Nova pessoa' : 'Editar pessoa'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nomeCtrl, decoration: const InputDecoration(labelText: 'Nome')),
            TextField(controller: idadeCtrl, decoration: const InputDecoration(labelText: 'Idade'), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          FilledButton(onPressed: () {
            final nome = nomeCtrl.text.trim();
            final idade = int.tryParse(idadeCtrl.text.trim()) ?? 0;
            final p = Pessoa(id: pessoa?.id, nome: nome, idade: idade);
            Navigator.pop(context, p);
          }, child: const Text('Salvar')),
        ],
      ),
    );
    if (res != null) await store.salvar(res);
  }
}