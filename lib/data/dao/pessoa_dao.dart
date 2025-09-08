import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../domain/entities/pessoa.dart';

/// Data Access Object para operações SQL com pessoas
class PessoaDao {
  static const String _tableName = 'pessoas';
  static const String _dbName = 'meu_banco.db';

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Future<void> onCreate(Database db, int version) async {
      await db.execute('''
        CREATE TABLE $_tableName(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nome TEXT NOT NULL,
          idade INTEGER NOT NULL
        )
      ''');
    }

    if (kIsWeb) {
      return await databaseFactory.openDatabase(
        _dbName,
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: onCreate,
        ),
      );
    } else {
      final dbDir = await getDatabasesPath();
      final path = p.join(dbDir, _dbName);
      return await openDatabase(
        path,
        version: 1,
        onCreate: onCreate,
      );
    }
  }

  Future<int> inserir(Pessoa pessoa) async {
    final db = await database;
    return db.insert(
      _tableName,
      pessoa.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<Pessoa?> buscarPorId(int id) async {
    final db = await database;
    final result = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (result.isEmpty) return null;
    return Pessoa.fromMap(result.first);
  }

  Future<List<Pessoa>> listarTodas() async {
    final db = await database;
    final maps = await db.query(_tableName, orderBy: 'id DESC');
    return maps.map((m) => Pessoa.fromMap(m)).toList();
  }

  Future<int> atualizar(Pessoa pessoa) async {
    if (pessoa.id == null) return 0;
    final db = await database;
    return db.update(
      _tableName,
      pessoa.toMap(),
      where: 'id = ?',
      whereArgs: [pessoa.id],
    );
  }

  Future<int> remover(int id) async {
    final db = await database;
    return db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> fechar() async {
    await _database?.close();
    _database = null;
  }
}
