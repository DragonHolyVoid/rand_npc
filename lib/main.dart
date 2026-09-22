import 'package:flutter/material.dart';
import '../Services/generator.dart';
import '../screens/loading.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CharacterGenerator.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rand NPC',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
        useMaterial3: true,
      ),
      home: const LoadingPage(),);
  }
}
