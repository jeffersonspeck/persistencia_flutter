import 'package:flutter/material.dart';
import 'src/app/di.dart';
import 'src/app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies(); // encapsula toda a inicialização/DB por plataforma
  runApp(const MyApp());
}
