import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:persistencia_refactor/src/data/dao/pessoa_dao.dart';
import 'package:persistencia_refactor/src/data/repository/pessoa_repository.dart';
import 'package:persistencia_refactor/src/domain/pessoa.dart';

class _DaoMock extends Mock implements PessoaDao {}

void main() {
  test('Repository mapeia linhas em entidades', () async {
    final dao = _DaoMock();
    when(() => dao.queryAll()).thenAnswer((_) async => [
      {'id': 1, 'nome': 'Ana', 'idade': 22},
      {'id': 2, 'nome': 'Bruno', 'idade': 30},
    ]);
    final repo = PessoaRepositoryImpl(dao);
    final res = await repo.listar();
    res.when(
      ok: (pessoas) {
        expect(pessoas.length, 2);
        expect(pessoas.first.nome, 'Ana');
      },
      err: (_) => fail('Não deveria falhar'),
    );
  });
}
