# Refactor: Camadas, DAO/Repository, DB Factory, DI, Lints e Testes

## O que mudou
- Nova estrutura por camadas (UI, domínio, dados, app, core)
- `DatabaseFactory.create()` padroniza inicialização do SQLite por plataforma (mobile/desktop/Web WASM)
- DAO (`PessoaDao`) com SQL cru isolado e Repository (`PessoaRepository`) retornando `Result<T>`
- DI com `get_it`
- UI simples CRUD em cima de `PessoaStore` (ChangeNotifier)
- Lints e testes de unidade (mocktail)

## Como testar
1. `flutter pub get`
2. Mobile/Desktop: executar `flutter run` na plataforma desejada
3. Web: garantir `web/sqlite3.wasm` e `web/sqflite_sw.js` presentes (mantidos conforme projeto original), então `flutter run -d chrome`
4. `flutter test` para os testes de unidade

## Documentação
- Ver `ARCHITECTURE.md`
- Diagramas: `uml.svg` e `uml2.svg`

## Checklists
Ver `CHECKLISTS.md`.
