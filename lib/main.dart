import 'package:flutter/material.dart';
import 'app.dart';

import 'core/database/app_database.dart';

import 'core/network/dio_client.dart';
import 'core/network/open5e_client.dart';

import 'features/compendium/data/datasources/open5e_remote_datasources.dart';
import 'features/compendium/data/datasources/pagination_service.dart';

import 'features/compendium/data/repositories/compendium_repository_impl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database =
      AppDatabase();

  final dio =
      DioClient();

  final open5e =
      Open5eClient(
    dio.dio,
  );

  final pagination =
      PaginationService(
    open5e,
  );

  final datasource =
      Open5eRemoteDatasourceImpl(
    pagination,
  );

  final repository =
      CompendiumRepositoryImpl(
    remoteDatasource:
        datasource,
    database: database,
  );

  await repository.syncRaces();

  runApp(
    const MyApp(),
  );
}


