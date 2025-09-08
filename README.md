# Persistência Flutter - Grupo 3

## 📋 Descrição

Aplicativo Flutter para gerenciamento de pessoas com persistência local usando SQLite. O projeto implementa uma arquitetura limpa (Clean Architecture) com separação de responsabilidades e padrões de projeto adequados.

## 🏗️ Arquitetura

O projeto segue os princípios da Clean Architecture com as seguintes camadas:

- **Domain**: Entidades e interfaces de repositório
- **Data**: Implementações de acesso a dados (DAO e Repository)
- **Presentation**: UI e gerenciamento de estado
- **Core**: Configurações globais e utilitários

### Padrões Aplicados

- ✅ **Repository Pattern**: Desacopla lógica de negócio do acesso a dados
- ✅ **DAO Pattern**: Isola operações SQL
- ✅ **Factory Pattern**: Inicialização do banco por plataforma
- ✅ **Dependency Injection**: Usando GetIt
- ✅ **Result Pattern**: Tratamento type-safe de erros
- ✅ **Provider Pattern**: Gerenciamento de estado reativo

## 🚀 Funcionalidades

- ✅ CRUD completo de pessoas (Create, Read, Update, Delete)
- ✅ Validação de formulários
- ✅ Interface responsiva e intuitiva
- ✅ Suporte multiplataforma (Web, Mobile, Desktop)
- ✅ Tratamento de erros consistente
- ✅ Testes unitários

## 🛠️ Tecnologias

- **Flutter**: Framework de desenvolvimento
- **SQLite**: Banco de dados local
- **GetIt**: Injeção de dependência
- **Provider**: Gerenciamento de estado
- **sqflite**: Plugin SQLite para Flutter
- **sqflite_common_ffi**: Suporte para desktop
- **sqflite_common_ffi_web**: Suporte para web (WASM)

## 📦 Instalação

1. Clone o repositório:
```bash
git clone <url-do-repositorio>
cd persistencia_flutter_grupo_3
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute o projeto:
  ```bash
flutter run
```

## 🧪 Testes

Execute os testes unitários:
  ```bash
flutter test
```

## 📱 Plataformas Suportadas

- ✅ **Android**: SQLite nativo
- ✅ **iOS**: SQLite nativo  
- ✅ **Web**: SQLite via WASM
- ✅ **Windows**: SQLite via FFI
- ✅ **Linux**: SQLite via FFI
- ✅ **macOS**: SQLite via FFI

## 📁 Estrutura do Projeto

```
lib/
├── core/
│   ├── database/
│   │   └── database_factory.dart
│   ├── di/
│   │   └── dependency_injection.dart
│   └── result/
│       └── result.dart
├── domain/
│   ├── entities/
│   │   └── pessoa.dart
│   └── repositories/
│       └── pessoa_repository.dart
├── data/
│   ├── dao/
│   │   └── pessoa_dao.dart
│   └── repositories/
│       └── pessoa_repository_impl.dart
├── presentation/
│   ├── pages/
│   │   └── pessoas_page.dart
│   └── providers/
│       └── pessoa_provider.dart
└── main.dart
```

## 🔧 Configuração

O projeto configura automaticamente o provider SQLite baseado na plataforma:

- **Web**: `sqflite_common_ffi_web` (WASM)
- **Desktop**: `sqflite_common_ffi` (FFI)
- **Mobile**: `sqflite` (nativo)

## 📊 Diagrama de Arquitetura

Consulte o arquivo `uml_architecture.svg` para visualizar o diagrama completo da arquitetura.

## 📚 Documentação

- **ARCHITECTURE.md**: Documentação detalhada da arquitetura
- **uml_architecture.svg**: Diagrama UML da arquitetura

## 🐛 Resolução de Problemas

### Erro de SDK
Se encontrar erro de versão do SDK, verifique se o `pubspec.yaml` está configurado corretamente:
```yaml
environment:
  sdk: '>=3.8.1 <4.0.0'
```

### Problemas de Dependências
Execute:
```bash
flutter clean
flutter pub get
```

## 🤝 Contribuição

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 👥 Equipe

- **Grupo 3** - Desenvolvimento Mobile I

## 📞 Suporte

Para dúvidas ou problemas, abra uma issue no repositório.