import '../entities/inventaris.dart';
import '../entities/data_source_type.dart';

abstract class InventarisRepository {
  Future<List<Inventaris>> getAllInventaris();
  Future<void> addInventaris(Inventaris inventaris);
  Future<void> updateInventaris(int id, Inventaris inventaris);
  Future<void> deleteInventaris(int id);

  DataSourceType get currentSource ;
  void switchSource(DataSourceType);

}