import '../models/inventaris_model.dart';

abstract class InventarisDataSource {
  Future<List<InventarisModel>> getAllInventaris();
  Future<void> addInventaris(InventarisModel inventaris);
  Future<void> updateInventaris(int id, InventarisModel inventaris);
  Future<void> deleteInventaris(int id);
}