import 'package:flutter/material.dart';

import 'features/generator/presentation/screens/generator_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false,
      title:
          'Rand NPC',
      theme: ThemeData.dark(),
      home:
          const GeneratorScreen(),
    );
  }
}