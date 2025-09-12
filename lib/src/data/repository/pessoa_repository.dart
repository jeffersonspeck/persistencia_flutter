import '../../domain/pessoa.dart';
import '../../core/result.dart';
import '../dao/pessoa_dao.dart';

abstract interface class PessoaRepository {
  Future<Result<List<Pessoa>>> listar();
  Future<Result<Pessoa>> salvar(Pessoa p);
  Future<Result<void>> remover(int id);
}

class PessoaRepositoryImpl implements PessoaRepository {
  final PessoaDao _dao;
  PessoaRepositoryImpl(this._dao);

  @override
  Future<Result<List<Pessoa>>> listar() async {
    try {
      final rows = await _dao.queryAll();
      final pessoas = rows.map((m) => Pessoa(
        id: m[PessoaDao.colId] as int?,
        nome: m[PessoaDao.colNome] as String,
        idade: (m[PessoaDao.colIdade] as num).toInt(),
      )).toList();
      return Ok(pessoas);
    } catch (e, st) {
      return Err(Failure('db.read', 'Falha ao listar pessoas', cause: e, stackTrace: st));
    }
  }

  @override
  Future<Result<Pessoa>> salvar(Pessoa p) async {
    try {
      if (p.id == null) {
        final id = await _dao.insert(p);
        return Ok(p.copyWith(id: id));
      } else {
        await _dao.update(p);
        return Ok(p);
      }
    } catch (e, st) {
      return Err(Failure('db.write', 'Falha ao salvar pessoa', cause: e, stackTrace: st));
    }
  }

  @override
  Future<Result<void>> remover(int id) async {
    try {
      await _dao.delete(id);
      return const Ok(null);
    } catch (e, st) {
      return Err(Failure('db.delete', 'Falha ao remover pessoa', cause: e, stackTrace: st));
    }
  }
}
