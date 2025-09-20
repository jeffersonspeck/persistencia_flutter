// lib/data/daos/pessoa_dao.dart
import 'package:exemplo/data/database_factory.dart';
import 'package:exemplo/domain/pessoa.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart' hide DatabaseFactory;

class PessoaDao {
  static const String _table = 'pessoas';

  // Obter a instância do banco de dados através da Factory
  Future<Database> get _database async {
    return AppDatabaseFactory.database;
  }

  // CREATE
  Future<int> insert(Pessoa p) async {
    final db = await _database;
    return db.insert(_table, p.toMap(), conflictAlgorithm: ConflictAlgorithm.abort);
  }

  // READ by id
  Future<Map<String, dynamic>?> getById(int id) async {
    final db = await _database;
    final result = await db.query(_table, where: 'id = ?', whereArgs: [id], limit: 1);
    if (result.isEmpty) return null;
    return result.first;
  }

  // READ all
  Future<List<Map<String, dynamic>>> getAll() async {
    final db = await _database;
    final maps = await db.query(_table, orderBy: 'id DESC');
    return maps;
  }

  // UPDATE
  Future<int> update(Pessoa p) async {
    if (p.id == null) return 0;
    final db = await _database;
    return db.update(_table, p.toMap(), where: 'id = ?', whereArgs: [p.id]);
  }

  // DELETE
  Future<int> delete(int id) async {
    final db = await _database;
    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}