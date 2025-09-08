import '../../domain/entities/pessoa.dart';
import '../../domain/repositories/pessoa_repository.dart';
import '../../core/result/result.dart';
import '../dao/pessoa_dao.dart';

/// Implementação do repositório de pessoas
class PessoaRepositoryImpl implements PessoaRepository {
  final PessoaDao _dao;

  const PessoaRepositoryImpl(this._dao);

  @override
  Future<Result<int>> adicionar(Pessoa pessoa) async {
    try {
      final id = await _dao.inserir(pessoa);
      return Result.success(id);
    } catch (e) {
      return Result.failure('Erro ao adicionar pessoa: $e', e);
    }
  }

  @override
  Future<Result<Pessoa?>> buscarPorId(int id) async {
    try {
      final pessoa = await _dao.buscarPorId(id);
      return Result.success(pessoa);
    } catch (e) {
      return Result.failure('Erro ao buscar pessoa: $e', e);
    }
  }

  @override
  Future<Result<List<Pessoa>>> listarTodas() async {
    try {
      final pessoas = await _dao.listarTodas();
      return Result.success(pessoas);
    } catch (e) {
      return Result.failure('Erro ao listar pessoas: $e', e);
    }
  }

  @override
  Future<Result<bool>> atualizar(Pessoa pessoa) async {
    try {
      if (pessoa.id == null) {
        return Result.failure('ID da pessoa é obrigatório para atualização');
      }
      final linhasAfetadas = await _dao.atualizar(pessoa);
      return Result.success(linhasAfetadas > 0);
    } catch (e) {
      return Result.failure('Erro ao atualizar pessoa: $e', e);
    }
  }

  @override
  Future<Result<bool>> remover(int id) async {
    try {
      final linhasAfetadas = await _dao.remover(id);
      return Result.success(linhasAfetadas > 0);
    } catch (e) {
      return Result.failure('Erro ao remover pessoa: $e', e);
    }
  }
}
