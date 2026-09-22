import 'package:flutter/material.dart';
import 'package:rand_npc/Screens/home_screen.dart';
import '../services/generator.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({ super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  void initState() { super.initState(); _initialize();}

  Future<void> _initialize() async {
    await CharacterGenerator.initialize();

    if (!mounted) return;

    Navigator.pushReplacement( context, MaterialPageRoute( builder: (_) => const HomePage()));
  }

  @override
    Widget build(BuildContext context) {
      return const Scaffold ( body: Center(child: CircularProgressIndicator()));
    }
}