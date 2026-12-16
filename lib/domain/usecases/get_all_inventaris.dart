
import '../entities/inventaris.dart';
import '../repositories/inventaris_repository.dart';

class GetAllInventaris {
  final InventarisRepository repository;
  GetAllInventaris(this.repository);

  Future<List<Inventaris>> call() async => repository.getAllInventaris();

}