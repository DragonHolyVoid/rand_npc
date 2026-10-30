import '../../features/compendium/domain/repositories/compendium_repository.dart';

class SyncService {
  final CompendiumRepository repository;

  SyncService(this.repository);

  Future<void> syncCompendium() async { await repository.syncAll(); }
}