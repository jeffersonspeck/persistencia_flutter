import '../entities/pessoa.dart';
import '../../core/result/result.dart';

/// Interface do repositório de pessoas
abstract class PessoaRepository {
  Future<Result<int>> adicionar(Pessoa pessoa);

  Future<Result<Pessoa?>> buscarPorId(int id);

  Future<Result<List<Pessoa>>> listarTodas();

  Future<Result<bool>> atualizar(Pessoa pessoa);

  Future<Result<bool>> remover(int id);
}
