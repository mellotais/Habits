import 'package:flutter/material.dart';
import 'package:ob/database/objectbox_database.dart';
import './iu/habitos_page.dart';

late final ObjectBoxDatabase objectBox;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  objectBox = await ObjectBoxDatabase.create();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rastreador de Hábitos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HabitosPage(),
    );
  }
}
