import 'package:sqflite/sqflite.dart' as sqflite;
import '../../domain/pessoa.dart';

class PessoaDao {
  final sqflite.Database _db;
  PessoaDao(this._db);

  static const table = 'pessoa';
  static const colId = 'id';
  static const colNome = 'nome';
  static const colIdade = 'idade';

  Future<int> insert(Pessoa p) async {
    return _db.insert(table, {colNome: p.nome, colIdade: p.idade});
  }

  Future<int> update(Pessoa p) async {
    if (p.id == null) throw ArgumentError('Pessoa.id é obrigatório para update');
    return _db.update(
      table,
      {colNome: p.nome, colIdade: p.idade},
      where: '$colId = ?',
      whereArgs: [p.id],
    );
  }

  Future<int> delete(int id) async {
    return _db.delete(table, where: '$colId = ?', whereArgs: [id]);
  }

  Future<List<Map<String, Object?>>> queryAll() async {
    return _db.query(table, orderBy: '$colNome ASC');
  }
}
