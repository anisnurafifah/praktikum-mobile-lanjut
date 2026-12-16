import 'package:equatable/equatable.dart';

class Inventaris extends Equatable {
  final int id;
  final String kodeBarang;
  final String namaBarang;
  final String kategori;
  final String lokasiPenyimpanan;
  final DateTime tanggalPengadaan;
  final int jumlahStok;
  final String kondisi;
  final double hargaSatuan;
  final int tahunPengadaan;

  const Inventaris({
    required this.id,
    required this.kodeBarang,
    required this.namaBarang,
    required this.kategori,
    required this.lokasiPenyimpanan,
    required this.tanggalPengadaan,
    required this.jumlahStok,
    required this.kondisi,
    required this.hargaSatuan,
    required this.tahunPengadaan,
  });

  
  double get nilaiAset => jumlahStok * hargaSatuan;

  Inventaris copyWith({
    int? id,
    String? kodeBarang,
    String? namaBarang,
    String? kategori,
    String? lokasiPenyimpanan,
    DateTime? tanggalPengadaan,
    int? jumlahStok,
    String? kondisi,
    double? hargaSatuan,
    int? tahunPengadaan,
  }) {
    return Inventaris(
      id: id ?? this.id,
      kodeBarang: kodeBarang ?? this.kodeBarang,
      namaBarang: namaBarang ?? this.namaBarang,
      kategori: kategori ?? this.kategori,
      lokasiPenyimpanan: lokasiPenyimpanan ?? this.lokasiPenyimpanan,
      tanggalPengadaan: tanggalPengadaan ?? this.tanggalPengadaan,
      jumlahStok: jumlahStok ?? this.jumlahStok,
      kondisi: kondisi ?? this.kondisi,
      hargaSatuan: hargaSatuan ?? this.hargaSatuan,
      tahunPengadaan: tahunPengadaan ?? this.tahunPengadaan,
    );
  }

  @override
  List<Object?> get props => [
        id,
        kodeBarang,
        namaBarang,
        kategori,
        lokasiPenyimpanan,
        tanggalPengadaan,
        jumlahStok,
        kondisi,
        hargaSatuan,
        tahunPengadaan,
      ];
}