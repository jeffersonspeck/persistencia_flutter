import 'package:exemplo/ui/pessoa_page.dart';
import 'package:exemplo/ui/store/pessoa_store.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:exemplo/data/daos/pessoa_dao.dart';
import 'package:exemplo/data/repositories/pessoa_repository_impl.dart';
import 'package:exemplo/domain/repositories/pessoa_repository.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<PessoaDao>(() => PessoaDao());
  getIt.registerLazySingleton<PessoaRepository>(
    () => PessoaRepositoryImpl(getIt.get<PessoaDao>()),
  );
  getIt.registerLazySingleton<PessoaStore>(
    () => PessoaStore(getIt.get<PessoaRepository>()),
  );
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const PessoasApp());
}

class PessoasApp extends StatelessWidget {
  const PessoasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Persistência Local (SQLite)',
      theme: ThemeData(useMaterial3: true),
      home: PessoasPage(store: getIt.get<PessoaStore>()),
      debugShowCheckedModeBanner: false,
    );
  }
}