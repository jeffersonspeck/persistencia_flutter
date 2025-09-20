Visão Geral da Arquitetura
Este projeto segue uma arquitetura baseada em camadas para garantir a separação de responsabilidades, alta coesão e baixo acoplamento. O objetivo é criar um código que seja fácil de manter, testar e escalar. O gerenciamento de dependências é feito com get_it, e o estado da aplicação é gerenciado com ValueNotifier para manter a interface de usuário simples e reativa.

Camadas da Aplicação
1. Camada de Apresentação (UI)
Localização: lib/ui

Responsabilidade: Exibir a interface para o usuário e capturar suas interações (toques, digitação, etc.).

Componentes-chave: PessoasPage.

Padrão de Design: A PessoasPage é um widget "burro" (stateless ou stateful com lógica mínima). Ele não tem lógica de negócio; apenas ouve as mudanças do PessoaStore e reconstrói a tela quando necessário.

2. Camada de Gerenciamento de Estado (Stores)
Localização: lib/domain/stores

Responsabilidade: Conter a lógica de negócio e o estado da tela (ex: a lista de pessoas, o estado de carregamento).

Componentes-chave: PessoaStore.

Padrão de Design: O PessoaStore utiliza ValueNotifier para armazenar o estado e notificar os "ouvintes" (os widgets da UI) quando os dados mudam. Ele interage com o PessoaRepository para realizar operações de dados.

3. Camada de Domínio (Repositórios)
Localização: lib/domain/repositories

Responsabilidade: Definir as interfaces de negócio da aplicação. Ela atua como uma ponte entre a lógica de negócio (PessoaStore) e a camada de dados, abstraindo a fonte de dados subjacente.

Componentes-chave: PessoaRepository (interface) e PessoaRepositoryImpl (implementação).

Padrão de Design: Uso de injeção de dependência para que o PessoaStore não dependa de uma implementação concreta, mas sim da interface PessoaRepository.

4. Camada de Dados (Data)
Localização: lib/data

Responsabilidade: Lidar com a lógica específica da fonte de dados (neste caso, o SQLite).

Componentes-chave: PessoaDao e AppDatabaseFactory. O AppDatabaseFactory lida com a inicialização do banco de dados, e o PessoaDao contém os métodos de CRUD (Create, Read, Update, Delete) diretamente relacionados à tabela de dados.

Fluxo de Dados e Dependências
O fluxo de dados segue um padrão unidirecional e hierárquico:

Início da Aplicação:

A função main() chama setupDependencies().

O get_it registra as instâncias de AppDatabaseFactory, PessoaDao, PessoaRepositoryImpl e PessoaStore.

Interação do Usuário:

O usuário interage com a PessoasPage (ex: toca no botão "Adicionar").

A PessoasPage chama um método no PessoaStore (ex: store.salvar()).

O PessoaStore chama um método no PessoaRepository (ex: repository.insert()).

O PessoaRepository chama o método correspondente no PessoaDao, que executa a operação no banco de dados.

Atualização da UI:

Após a operação de dados, o PessoaStore atualiza seu ValueNotifier (pessoas.value = ...).

O ValueListenableBuilder na PessoasPage detecta a mudança e reconstrói a parte da UI que exibe a lista, mostrando os dados atualizados.

Decisões de Design
Injeção de Dependência (get_it): Utilizada para desacoplar as camadas. Isso facilita a substituição de componentes (ex: trocar o SQLite por um banco de dados em nuvem) e a criação de mocks para testes unitários.

Gerenciamento de Estado (ValueNotifier): Escolhido por sua simplicidade e desempenho. É ideal para gerenciar o estado de uma única tela ou um conjunto pequeno de telas sem a complexidade de soluções maiores como BLoC ou MobX, a menos que o projeto exija.