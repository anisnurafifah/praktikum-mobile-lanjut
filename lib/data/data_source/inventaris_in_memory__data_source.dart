import '../models/inventaris_model.dart';
import 'inventaris_data_source.dart';

abstract class InventarisInMemoryDataSource implements InventarisDataSource {}

class InventarisInMemoryDataSourceImpl implements InventarisInMemoryDataSource {
  int _nextId = 3;

  final List<InventarisModel> _storage = [
    InventarisModel(
      id: 1,
      kodeBarang: "KMP-001",
      namaBarang: "Komputer Desktop (In-Memory)",
      kategori: "Komputer",
      lokasiPenyimpanan: "Lab Komputer 1",
      tanggalPengadaan: DateTime(2023, 1, 15),
      jumlahStok: 20,
      kondisi: "Baik",
      hargaSatuan: 8500000,
      tahunPengadaan: 2023,
    ),
    InventarisModel(
      id: 2,
      kodeBarang: "JRG-001",
      namaBarang: "Router Mikrotik (In-Memory)",
      kategori: "Jaringan",
      lokasiPenyimpanan: "Lab Jaringan",
      tanggalPengadaan: DateTime(2022, 6, 10),
      jumlahStok: 5,
      kondisi: "Perlu Perbaikan",
      hargaSatuan: 1200000,
      tahunPengadaan: 2022,
    ),
  ];

  @override
  Future<List<InventarisModel>> getAllInventaris() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return List.unmodifiable(_storage);
  }

  @override
  Future<void> addInventaris(InventarisModel inventaris) async {
    final kembar = _storage.any((m) => m.kodeBarang == inventaris.kodeBarang);
    if (kembar) {
      throw Exception("Kode barang '${inventaris.kodeBarang}' sudah terdaftar!");
    }
    _storage.add(InventarisModel.fromEntity(inventaris.copyWith(id: _nextId)));
    _nextId++;
  }

  @override
  Future<void> updateInventaris(int id, InventarisModel inventaris) async {
    final index = _storage.indexWhere((m) => m.id == id);
    if (index == -1) throw Exception("Data tidak ditemukan");

    final kembar = _storage.any(
      (m) => m.kodeBarang == inventaris.kodeBarang && m.id != id,
    );
    if (kembar) {
      throw Exception("Kode barang '${inventaris.kodeBarang}' sudah terdaftar!");
    }
    _storage[index] = InventarisModel.fromEntity(inventaris.copyWith(id: id));
  }

  @override
  Future<void> deleteInventaris(int id) async {
    _storage.removeWhere((m) => m.id == id);
  }
}