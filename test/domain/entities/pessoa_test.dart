import 'package:flutter_test/flutter_test.dart';
import 'package:exemplo/domain/entities/pessoa.dart';

void main() {
  group('Pessoa', () {
    test('cria pessoa com todos os campos', () {
      const pessoa = Pessoa(
        id: 1,
        nome: 'João Silva',
        idade: 30,
      );

      expect(pessoa.id, 1);
      expect(pessoa.nome, 'João Silva');
      expect(pessoa.idade, 30);
    });

    test('cria pessoa sem ID', () {
      const pessoa = Pessoa(
        nome: 'Maria Santos',
        idade: 25,
      );

      expect(pessoa.id, null);
      expect(pessoa.nome, 'Maria Santos');
      expect(pessoa.idade, 25);
    });

    test('cria cópia com copyWith', () {
      const pessoaOriginal = Pessoa(
        id: 1,
        nome: 'João Silva',
        idade: 30,
      );

      final pessoaAtualizada = pessoaOriginal.copyWith(
        nome: 'João Santos',
        idade: 31,
      );

      expect(pessoaAtualizada.id, 1);
      expect(pessoaAtualizada.nome, 'João Santos');
      expect(pessoaAtualizada.idade, 31);
    });

    test('converte para Map', () {
      const pessoa = Pessoa(
        id: 1,
        nome: 'João Silva',
        idade: 30,
      );

      final map = pessoa.toMap();

      expect(map['id'], 1);
      expect(map['nome'], 'João Silva');
      expect(map['idade'], 30);
    });

    test('cria a partir de Map', () {
      final map = {
        'id': 1,
        'nome': 'João Silva',
        'idade': 30,
      };

      final pessoa = Pessoa.fromMap(map);

      expect(pessoa.id, 1);
      expect(pessoa.nome, 'João Silva');
      expect(pessoa.idade, 30);
    });

    test('compara pessoas corretamente', () {
      const pessoa1 = Pessoa(
        id: 1,
        nome: 'João Silva',
        idade: 30,
      );

      const pessoa2 = Pessoa(
        id: 1,
        nome: 'João Silva',
        idade: 30,
      );

      const pessoa3 = Pessoa(
        id: 2,
        nome: 'João Silva',
        idade: 30,
      );

      expect(pessoa1, equals(pessoa2));
      expect(pessoa1, isNot(equals(pessoa3)));
    });
  });
}
