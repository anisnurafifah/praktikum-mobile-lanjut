import '../entities/inventaris.dart';
import '../repositories/inventaris_repository.dart';

class AddInventaris {
  final InventarisRepository repository;

  AddInventaris(this.repository);

  Future<void> call(Inventaris inventaris) async =>
      repository.addInventaris(inventaris);
}