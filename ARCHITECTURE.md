# Arquitetura

## Objetivos
- Separar responsabilidades (UI, domínio, dados) e eliminar o *god file* `main.dart`.
- Aplicar padrões: **DAO + Repository**, **Factory de Database**, **DI com get_it**.
- Melhorar testabilidade (unit/widget) e qualidade (lints, cobertura mínima).
- Padronizar inicialização do SQLite por plataforma (mobile/desktop/Web WASM) sem `if`s espalhados.

## Camadas
```
lib/
  src/
    core/           -> tipos transversais (Result/Failure)
    domain/         -> entidades de negócio (ex.: Pessoa)
    data/           -> acesso a dados
      db/           -> DatabaseFactory (escolha por plataforma)
      dao/          -> SQL cru (ex.: PessoaDao)
      repository/   -> interface + implementação orquestrando DAO e mapeando domínio
    ui/             -> páginas/stores com Provider/ChangeNotifier
    app/            -> composição (DI + MaterialApp)
```

## Fluxo
UI (Store) → Repository (Result<T>) → DAO (SQL) → Database

## Inicialização do DB
Toda a lógica de seleção da *factory* por plataforma está encapsulada em `DatabaseFactory.create()`, que escolhe:
- **Web**: `sqflite_common_ffi_web` (usa `sqlite3.wasm` e `sqflite_sw.js` já em `web/`).
- **Desktop**: `sqflite_common_ffi`.
- **Mobile**: `sqflite` nativo.

## DI
`get_it` registra `Database`, `PessoaDao`, `PessoaRepository` e `PessoaStore` em `configureDependencies()`.

## Tratamento de erros
`Result<T>` com `Ok/Err` encapsula I/O/SQL e permite mensagens consistentes. Repositórios capturam exceções e retornam `Err(Failure(...))`.

## Trade-offs
- `sqflite*` mantém uma API uniforme mas adiciona *overhead* de *adapters*. Em apps maiores, considerar camadas de *use cases*.
- Evitamos codegen (freezed/json) para reduzir complexidade no PR inicial.
