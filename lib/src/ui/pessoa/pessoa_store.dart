import 'package:flutter/foundation.dart';
import '../../domain/pessoa.dart';
import '../../core/result.dart';
import '../../data/repository/pessoa_repository.dart';

class PessoaStore extends ChangeNotifier {
  final PessoaRepository _repo;
  PessoaStore(this._repo);

  List<Pessoa> pessoas = const [];
  bool loading = false;
  String? error;

  Future<void> carregar() async {
    loading = true; error = null; notifyListeners();
    final r = await _repo.listar();
    r.when(
      ok: (data) { pessoas = data; },
      err: (f) { error = f.message; },
    );
    loading = false; notifyListeners();
  }

  Future<void> salvar(Pessoa p) async {
    final r = await _repo.salvar(p);
    r.when(
      ok: (_) => carregar(),
      err: (f) { error = f.message; notifyListeners(); },
    );
  }

  Future<void> remover(int id) async {
    final r = await _repo.remover(id);
    r.when(
      ok: (_) => carregar(),
      err: (f) { error = f.message; notifyListeners(); },
    );
  }
}
