import '../../domain/entities/inventaris.dart';

class InventarisModel extends Inventaris {
  const InventarisModel({
    required super.id,
    required super.kodeBarang,
    required super.namaBarang,
    required super.kategori,
    required super.lokasiPenyimpanan,
    required super.tanggalPengadaan,
    required super.jumlahStok,
    required super.kondisi,
    required super.hargaSatuan,
    required super.tahunPengadaan,
  });

  factory InventarisModel.fromJson(Map<String, dynamic> json) {
    return InventarisModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      kodeBarang: json['kode_barang']?.toString() ?? '',
      namaBarang: json['nama_barang']?.toString() ?? '',
      kategori: json['kategori']?.toString() ?? '',
      lokasiPenyimpanan: json['lokasi_penyimpanan']?.toString() ?? '',
      tanggalPengadaan:
          DateTime.tryParse(json['tanggal_pengadaan']?.toString() ?? '')
                  ?.toLocal() ??
              DateTime.now(),
      jumlahStok: json['jumlah_stok'] is int
          ? json['jumlah_stok'] as int
          : int.tryParse(json['jumlah_stok']?.toString() ?? '0') ?? 0,
      kondisi: json['kondisi']?.toString() ?? '',
      hargaSatuan: json['harga_satuan'] is num
          ? (json['harga_satuan'] as num).toDouble()
          : double.tryParse(json['harga_satuan']?.toString() ?? '0') ?? 0.0,
      tahunPengadaan: json['tahun_pengadaan'] is int
          ? json['tahun_pengadaan'] as int
          : int.tryParse(json['tahun_pengadaan']?.toString() ?? '0') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kode_barang': kodeBarang,
      'nama_barang': namaBarang,
      'kategori': kategori,
      'lokasi_penyimpanan': lokasiPenyimpanan,
      'tanggal_pengadaan': tanggalPengadaan.toIso8601String(),
      'jumlah_stok': jumlahStok,
      'kondisi': kondisi,
      'harga_satuan': hargaSatuan,
      'tahun_pengadaan': tahunPengadaan,
    };
  }

  factory InventarisModel.fromEntity(Inventaris entity) {
    return InventarisModel(
      id: entity.id,
      kodeBarang: entity.kodeBarang,
      namaBarang: entity.namaBarang,
      kategori: entity.kategori,
      lokasiPenyimpanan: entity.lokasiPenyimpanan,
      tanggalPengadaan: entity.tanggalPengadaan,
      jumlahStok: entity.jumlahStok,
      kondisi: entity.kondisi,
      hargaSatuan: entity.hargaSatuan,
      tahunPengadaan: entity.tahunPengadaan,
    );
  }

  Inventaris toEntity() {
    return Inventaris(
      id: id,
      kodeBarang: kodeBarang,
      namaBarang: namaBarang,
      kategori: kategori,
      lokasiPenyimpanan: lokasiPenyimpanan,
      tanggalPengadaan: tanggalPengadaan,
      jumlahStok: jumlahStok,
      kondisi: kondisi,
      hargaSatuan: hargaSatuan,
      tahunPengadaan: tahunPengadaan,
    );
  }
}