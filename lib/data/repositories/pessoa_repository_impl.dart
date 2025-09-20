import 'package:exemplo/data/daos/pessoa_dao.dart';
import 'package:exemplo/domain/pessoa.dart';
import 'package:exemplo/domain/repositories/pessoa_repository.dart';
import 'package:exemplo/domain/result.dart';

class PessoaRepositoryImpl implements PessoaRepository {
  final PessoaDao _dao;

  PessoaRepositoryImpl(this._dao);

  @override
  Future<Result<int>> delete(int id) async {
    try {
      final result = await _dao.delete(id);
      return Success(result);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<List<Pessoa>>> getAll() async {
    try {
      final maps = await _dao.getAll();
      final pessoas = maps.map((m) => Pessoa.fromMap(m)).toList();
      return Success(pessoas);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Pessoa?>> getById(int id) async {
    try {
      final map = await _dao.getById(id);
      if (map == null) {
        return Success(null);
      }
      final pessoa = Pessoa.fromMap(map);
      return Success(pessoa);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<int>> insert(Pessoa p) async {
    try {
      final result = await _dao.insert(p);
      return Success(result);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<int>> update(Pessoa p) async {
    try {
      final result = await _dao.update(p);
      return Success(result);
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}