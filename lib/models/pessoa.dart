class Pessoa {
  final int? id;
  final String nome;
  final int? idade;
  
  Pessoa({this.id, required this.nome, this.idade});
  
  factory Pessoa.fromMap(Map<String, dynamic> map) {
    return Pessoa(
      id: map['id'],
      nome: map['nome'],
      idade: map['idade'],
    );
  }
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'idade': idade,
    };
  }
  
  Pessoa copyWith({
    int? id,
    String? nome,
    int? idade,
  }) {
    return Pessoa(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      idade: idade ?? this.idade,
    );
  }

  @override
  String toString() => 'Pessoa(id: $id, nome: $nome, idade: $idade)';

}