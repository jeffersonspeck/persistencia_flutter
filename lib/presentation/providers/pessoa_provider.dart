import 'package:flutter/foundation.dart';
import '../../domain/entities/pessoa.dart';
import '../../domain/repositories/pessoa_repository.dart';

/// Provider de estado para gerenciar pessoas na UI
class PessoaProvider extends ChangeNotifier {
  final PessoaRepository _repository;

  PessoaProvider(this._repository);

  List<Pessoa> _pessoas = [];
  bool _isLoading = false;
  String? _error;

  List<Pessoa> get pessoas => _pessoas;

  bool get isLoading => _isLoading;

  String? get error => _error;

  Future<void> carregarPessoas() async {
    _setLoading(true);
    _clearError();

    final result = await _repository.listarTodas();
    
    result.onSuccess((pessoas) {
      _pessoas = pessoas;
      notifyListeners();
    }).onFailure((message, _) {
      _setError(message);
    });

    _setLoading(false);
  }

  Future<bool> adicionarPessoa(Pessoa pessoa) async {
    _setLoading(true);
    _clearError();

    final result = await _repository.adicionar(pessoa);
    
    bool success = false;
    result.onSuccess((id) {
      carregarPessoas();
      success = true;
    }).onFailure((message, _) {
      _setError(message);
    });

    _setLoading(false);
    return success;
  }

  Future<bool> atualizarPessoa(Pessoa pessoa) async {
    _setLoading(true);
    _clearError();

    final result = await _repository.atualizar(pessoa);
    
    bool success = false;
    result.onSuccess((updated) {
      if (updated) {
        carregarPessoas();
        success = true;
      } else {
        _setError('Pessoa não foi encontrada para atualização');
      }
    }).onFailure((message, _) {
      _setError(message);
    });

    _setLoading(false);
    return success;
  }

  Future<bool> removerPessoa(int id) async {
    _setLoading(true);
    _clearError();

    final result = await _repository.remover(id);
    
    bool success = false;
    result.onSuccess((removed) {
      if (removed) {
        _pessoas.removeWhere((p) => p.id == id);
        notifyListeners();
        success = true;
      } else {
        _setError('Pessoa não foi encontrada para remoção');
      }
    }).onFailure((message, _) {
      _setError(message);
    });

    _setLoading(false);
    return success;
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }
}
