import 'package:flutter/foundation.dart';

import 'package:exemplo/domain/pessoa.dart';
import 'package:exemplo/domain/repositories/pessoa_repository.dart';
import 'package:exemplo/domain/result.dart';

class PessoaStore {
  final PessoaRepository repository;

  // Usa um ValueNotifier para gerenciar a lista de pessoas
  final ValueNotifier<List<Pessoa>> pessoas = ValueNotifier([]);

  // Um ValueNotifier para gerenciar o estado de carregamento
  final ValueNotifier<bool> isLoading = ValueNotifier(false);

  PessoaStore(this.repository);

  Future<void> loadPessoas() async {
    isLoading.value = true;
    final result = await repository.getAll();
    if (result is Success) {
      pessoas.value = (result as Success).data;
    }
    isLoading.value = false;
  }
}