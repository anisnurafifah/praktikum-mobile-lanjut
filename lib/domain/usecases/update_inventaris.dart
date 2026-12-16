import '../entities/inventaris.dart';
import '../repositories/inventaris_repository.dart';

class UpdateInventaris {
  final InventarisRepository repository;

  UpdateInventaris(this.repository);

  Future<void> call(int id, Inventaris inventaris) async =>
      repository.updateInventaris(id, inventaris);
}