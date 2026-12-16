import '../repositories/inventaris_repository.dart';

class DeleteInventaris {
  final InventarisRepository repository;

  DeleteInventaris(this.repository);

  Future<void> call(int id) async => repository.deleteInventaris(id);
}