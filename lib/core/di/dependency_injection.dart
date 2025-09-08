import 'package:get_it/get_it.dart';
import '../database/database_factory.dart';
import '../../domain/repositories/pessoa_repository.dart';
import '../../data/dao/pessoa_dao.dart';
import '../../data/repositories/pessoa_repository_impl.dart';
import '../../presentation/providers/pessoa_provider.dart';

/// Configuração de injeção de dependência
final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  await DatabaseFactory.initialize();

  getIt.registerLazySingleton<PessoaDao>(() => PessoaDao());

  getIt.registerLazySingleton<PessoaRepository>(
    () => PessoaRepositoryImpl(getIt<PessoaDao>()),
  );

  getIt.registerFactory<PessoaProvider>(
    () => PessoaProvider(getIt<PessoaRepository>()),
  );
}

Future<void> resetDependencies() async {
  await getIt.reset();
}
