import '../entities/data_source_type.dart';
import '../repositories/inventaris_repository.dart';

class SwitchDataSource {
  final InventarisRepository repository;

  SwitchDataSource(this.repository);

  void call(DataSourceType type) => repository.switchSource(type);
}