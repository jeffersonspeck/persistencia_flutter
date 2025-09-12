class Pessoa {
  final int? id;
  final String nome;
  final int idade;
  const Pessoa({this.id, required this.nome, required this.idade});

  Pessoa copyWith({int? id, String? nome, int? idade}) =>
      Pessoa(id: id ?? this.id, nome: nome ?? this.nome, idade: idade ?? this.idade);
}
