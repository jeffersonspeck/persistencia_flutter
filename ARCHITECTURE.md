# Arquitetura do Projeto - Persistência Flutter

## Visão Geral

Este projeto implementa uma arquitetura limpa (Clean Architecture) para um aplicativo Flutter de gerenciamento de pessoas com persistência local usando SQLite. A arquitetura separa responsabilidades em camadas bem definidas, facilitando manutenção, testes e evolução do código.

## Estrutura de Camadas

### 1. Domain (Domínio)
**Localização**: `lib/domain/`

- **Entities**: Entidades de negócio (`pessoa.dart`)
- **Repositories**: Interfaces dos repositórios (`pessoa_repository.dart`)
    z
**Responsabilidades**:
- Define as regras de negócio
- Contém as entidades principais
- Define contratos (interfaces) para acesso a dados
- Independente de frameworks e tecnologias

### 2. Data (Dados)
**Localização**: `lib/data/`

- **DAO**: Data Access Objects (`pessoa_dao.dart`)
- **Repositories**: Implementações dos repositórios (`pessoa_repository_impl.dart`)

**Responsabilidades**:
- Implementa acesso aos dados (SQLite)
- Mapeia dados entre banco e entidades
- Implementa os contratos definidos no domínio
- Trata erros de I/O e SQL

### 3. Presentation (Apresentação)
**Localização**: `lib/presentation/`

- **Pages**: Telas da aplicação (`pessoas_page.dart`)
- **Providers**: Gerenciamento de estado (`pessoa_provider.dart`)

**Responsabilidades**:
- Interface do usuário
- Gerenciamento de estado da UI
- Interação com o usuário
- Consumo dos serviços do domínio

### 4. Core (Núcleo)
**Localização**: `lib/core/`

- **Database**: Factory para inicialização do banco (`database_factory.dart`)
- **DI**: Injeção de dependência (`dependency_injection.dart`)
- **Result**: Tipo para tratamento de erros (`result.dart`)

**Responsabilidades**:
- Configurações globais
- Injeção de dependência
- Utilitários compartilhados
- Tratamento de erros

## Padrões de Projeto Aplicados

### 1. Repository Pattern
- **Interface**: `PessoaRepository` no domínio
- **Implementação**: `PessoaRepositoryImpl` na camada de dados
- **Benefício**: Desacopla a lógica de negócio do acesso a dados

### 2. DAO (Data Access Object)
- **Implementação**: `PessoaDao`
- **Responsabilidade**: Operações SQL isoladas
- **Benefício**: Encapsula detalhes de acesso ao banco

### 3. Factory Pattern
- **Implementação**: `DatabaseFactory`
- **Responsabilidade**: Inicialização do banco por plataforma
- **Benefício**: Encapsula lógica de escolha do provider SQLite

### 4. Dependency Injection
- **Framework**: GetIt
- **Configuração**: `dependency_injection.dart`
- **Benefício**: Facilita testes e reduz acoplamento

### 5. Result Pattern
- **Implementação**: `Result<T>`
- **Responsabilidade**: Tratamento type-safe de erros
- **Benefício**: Elimina exceções não tratadas

### 6. Provider Pattern
- **Framework**: Provider (Flutter)
- **Implementação**: `PessoaProvider`
- **Responsabilidade**: Gerenciamento de estado da UI
- **Benefício**: Reatividade e separação de responsabilidades

## Fluxo de Dados

```
UI (PessoasPage) 
    ↓
Provider (PessoaProvider)
    ↓
Repository (PessoaRepository)
    ↓
DAO (PessoaDao)
    ↓
Database (SQLite)
```

## Inicialização por Plataforma

O `DatabaseFactory` gerencia automaticamente a escolha do provider SQLite:

- **Web**: `sqflite_common_ffi_web` (WASM)
- **Desktop**: `sqflite_common_ffi` (FFI)
- **Mobile**: `sqflite` (nativo)

## Tratamento de Erros

Todos os erros são encapsulados no tipo `Result<T>`:

```dart
// Sucesso
Result.success(data)

// Erro
Result.failure(message, error)
```

Isso elimina exceções não tratadas e fornece feedback consistente para a UI.

## Testabilidade

A arquitetura facilita testes através de:

1. **Injeção de Dependência**: Permite mock de dependências
2. **Separação de Responsabilidades**: Cada camada pode ser testada isoladamente
3. **Interfaces**: Permite implementações de teste
4. **Result Pattern**: Facilita verificação de cenários de erro

## Trade-offs

### Vantagens
- ✅ Código organizado e manutenível
- ✅ Fácil de testar
- ✅ Baixo acoplamento
- ✅ Alta coesão
- ✅ Tratamento consistente de erros
- ✅ Suporte multiplataforma

### Desvantagens
- ❌ Mais arquivos e complexidade inicial
- ❌ Curva de aprendizado para desenvolvedores
- ❌ Overhead para projetos simples

## Evolução Futura

A arquitetura permite facilmente:

1. **Adicionar novas entidades**: Seguir o mesmo padrão
2. **Mudar fonte de dados**: Implementar nova interface de repositório
3. **Adicionar validações**: No domínio ou na camada de dados
4. **Implementar cache**: No repositório
5. **Adicionar logging**: Em qualquer camada
6. **Mudar UI**: Sem afetar lógica de negócio

## Conclusão

Esta arquitetura elimina os "code smells" identificados:
- ❌ God file: Responsabilidades separadas
- ❌ Tight coupling: Interfaces e DI
- ❌ Low cohesion: Cada classe tem uma responsabilidade
- ❌ Primitive obsession: Entidades tipadas
- ❌ Shotgun surgery: Mudanças isoladas por camada
- ❌ No error boundary: Result pattern

O resultado é um código mais limpo, testável e melhor manutenção.
