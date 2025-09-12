import 'package:flutter/material.dart';
import '../ui/pessoa/pessoa_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Persistência Refactor',
      theme: ThemeData(useMaterial3: true),
      home: const PessoaPage(),
    );
  }
}
