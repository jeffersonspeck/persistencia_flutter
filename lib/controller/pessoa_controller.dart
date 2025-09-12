import 'package:flutter/material.dart';
import '../models/pessoa.dart';
import '../models/database/database_provider.dart';

class PessoaController extends ChangeNotifier {
  final DatabaseProvider _db = DatabaseProvider.instance;
  
  List<Pessoa> _pessoas = [];
  bool _isLoading = false;
  String? _error;
  
  List<Pessoa> get pessoas => _pessoas;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Carregar todas as pessoas
  Future<void> loadPessoas() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final maps = await _db.getAll();
      _pessoas = maps.map((map) => Pessoa.fromMap(map)).toList();
      _isLoading = false;
      _error = null;
    } catch (e) {
      _error = 'Erro ao carregar pessoas: $e';
      _isLoading = false;
    }
    
    notifyListeners();
  }
  
  // Buscar pessoa por ID
  Future<Pessoa?> getPessoaById(int id) async {
    try {
      final map = await _db.getById(id);
      return map != null ? Pessoa.fromMap(map) : null;
    } catch (e) {
      _error = 'Erro ao buscar pessoa: $e';
      notifyListeners();
      return null;
    }
  }
  
  // Adicionar ou atualizar pessoa
  Future<bool> savePessoa(Pessoa pessoa) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      if (pessoa.id == null) {
        // INSERT
        await _db.insert(pessoa.toMap());
      } else {
        // UPDATE
        await _db.update(pessoa.id!, pessoa.toMap());
      }
      
      await loadPessoas(); // Recarrega a lista
      return true;
    } catch (e) {
      _error = 'Erro ao salvar pessoa: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  // Excluir pessoa
  Future<bool> deletePessoa(int id) async {
    try {
      await _db.delete(id);
      await loadPessoas(); // Recarrega a lista
      return true;
    } catch (e) {
      _error = 'Erro ao excluir pessoa: $e';
      notifyListeners();
      return false;
    }
  }
  
  // Limpar erro
  void clearError() {
    _error = null;
    notifyListeners();
  }
}