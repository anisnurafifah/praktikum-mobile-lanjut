
import 'package:manajemen_inventaris/data/data_source/inventaris_data_source.dart';

import '../../domain/entities/data_source_type.dart';
import '../../domain/entities/inventaris.dart';
import '../../domain/repositories/inventaris_repository.dart';
import '../models/inventaris_model.dart';

class InventarisRepositoryImpl implements InventarisRepository {
  final InventarisDataSource inMemoryDataSource;
  final InventarisDataSource apiDataSource;

  DataSourceType _currentSource;

  InventarisRepositoryImpl({
    required this.inMemoryDataSource,
    required this.apiDataSource,
    DataSourceType initialSource = DataSourceType.inmemory,
  }) : _currentSource = initialSource;

  
  InventarisDataSource get _active =>
      _currentSource == DataSourceType.inmemory ? inMemoryDataSource : apiDataSource;

  @override
  DataSourceType get currentSource => _currentSource;

  @override
  void switchsource(DataSourceType type) {
    _currentSource = type;
  }

  @override
  Future<List<Inventaris>> getAllInventaris() async {
    final models = await _active.getAllInventaris();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> addInventaris(Inventaris inventaris) async {
    await _active.addInventaris(InventarisModel.fromEntity(inventaris));
  }

  @override
  Future<void> updateInventaris(int id, Inventaris inventaris) async {
    await _active.updateInventaris(id, InventarisModel.fromEntity(inventaris));
  }

  @override
  Future<void> deleteInventaris(int id) async {
    await _active.deleteInventaris(id);
  }

  @override
  void switchSource(DataSourceType) {
    // TODO: implement switchSource
  }

}