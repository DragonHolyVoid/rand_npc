import 'package:flutter/material.dart';

import 'engine/api/api_client.dart';
import 'engine/api/endpoints.dart';
import 'engine/api/open5e_api.dart';

import 'engine/database/repositories/character_repo.dart';
import 'engine/database/repositories/species_repo.dart';
import 'engine/database/repositories/classes_repo.dart';

import 'engine/services/character_assembly_service.dart';
import 'engine/services/hit_points_service.dart';
import 'engine/services/dice_service.dart';
import 'engine/services/character_generation_service.dart';
import 'engine/services/character_optimize_service.dart';
import 'engine/services/name_generation_service.dart';

import 'UI/splash_screen.dart';
import 'UI/widgets.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({ super.key});

  @override
  Widget build(BuildContext context) {

    final api = Open5EApi(ApiClient(baseUrl: Open5EEndpoints.baseUrl));
    final speciesRepo = SpeciesRepository(api);
    final classRepo = ClassRepository(api);
    final characterRepo = CharacterRepository();

    final diceService = DiceService();
    final nameService = NameGenerationService();
    final generationService = CharacterGenerationService(speciesRepo, classRepo, diceService);

    final optimizerService = CharacterOptimizerService();
    final hitPointsService = HitPointsService();

    final assemblyService = CharacterAssemblyService(generationService, optimizerService, hitPointsService, nameService, diceService, characterRepo);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Random NPC Generator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.headerRed),
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: AppColors.headerRed,
          foregroundColor: Colors.white
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.parchment,
            foregroundColor:  Colors.black,
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(
                color: Colors.black,
                width: 4
              )
            )
          ),
        ),
        cardTheme: CardThemeData(
          color: AppColors.parchment.withValues(alpha: 0.95),
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius:BorderRadius.circular(16))
        )
      ),

      home: SplashScreen(
        speciesRepository: speciesRepo,
        classRepository: classRepo,
        characterRepository: characterRepo,
        assemblyService: assemblyService)
      
    );
  }
} 


