import 'package:get_it/get_it.dart';
import '../core/result.dart';
import '../data/db/database_factory.dart';
import '../data/dao/pessoa_dao.dart';
import '../data/repository/pessoa_repository.dart';
import '../ui/pessoa/pessoa_store.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  final db = await DatabaseFactory.create(); // escolhe por plataforma
  sl.registerSingleton(db);

  sl.registerLazySingleton<PessoaDao>(() => PessoaDao(sl()));
  sl.registerLazySingleton<PessoaRepository>(
    () => PessoaRepositoryImpl(sl<PessoaDao>()),
  );

  sl.registerFactory<PessoaStore>(() => PessoaStore(sl<PessoaRepository>()));
}
