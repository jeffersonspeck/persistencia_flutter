import 'package:exemplo/domain/pessoa.dart';
import 'package:exemplo/domain/result.dart';

abstract interface class PessoaRepository {
  Future<Result<int>> insert(Pessoa p);
  Future<Result<Pessoa?>> getById(int id);
  Future<Result<List<Pessoa>>> getAll();
  Future<Result<int>> update(Pessoa p);
  Future<Result<int>> delete(int id);
}