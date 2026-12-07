import 'package:material_ui/material_ui.dart';

/// Model data destinasi wisata Sumatera Utara.
class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.kabupatenKota,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
    this.gambarAsset,
  });

  final int id;
  final String nama;
  final String kabupatenKota;
  final String kategori;
  final String deskripsi;
  final int? hargaTiket;
  final IconData ikon;
  final Color warna;
  final String? gambarAsset;

  String get labelTiket {
    final harga = hargaTiket;
    if (harga == null || harga <= 0) return 'Gratis';
    return harga.rupiah;
  }
}

const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    kabupatenKota: 'Kab. Simalungun',
    kategori: 'Wisata Danau',
    deskripsi:
        'Danau vulkanik terbesar di Asia Tenggara yang dikelilingi perbukitan hijau dengan udara sejuk dan pemandangan kaldera yang memukau.',
    hargaTiket: null,
    ikon: Icons.water,
    warna: Color(0xFF1A4B84),
    gambarAsset: 'assets/images/destinasi/danau-toba.jpg',
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    kabupatenKota: 'Kab. Langkat',
    kategori: 'Hutan & Satwa',
    deskripsi:
        'Kawasan ekowisata di tepi Sungai Bahorok yang berbatasan dengan Taman Nasional Gunung Leuser, terkenal dengan orangutan Sumatera dan trekking hutan.',
    hargaTiket: 25000,
    ikon: Icons.forest,
    warna: Color(0xFF2E7D32),
    gambarAsset: 'assets/images/destinasi/bukit-lawang.jpg',
  ),
  Destinasi(
    id: 3,
    nama: 'Merdeka Walk',
    kabupatenKota: 'Kota Medan',
    kategori: 'Kuliner & Kota',
    deskripsi:
        'Pusat kuliner terbuka legendaris di jantung Lapangan Merdeka Medan yang ramai pada sore hingga malam hari dengan beragam hidangan lokal dan modern.',
    hargaTiket: null,
    ikon: Icons.restaurant,
    warna: Color(0xFFC68A00),
    gambarAsset: 'assets/images/destinasi/merdeka-walk.jpg',
  ),
  Destinasi(
    id: 4,
    nama: 'Air Terjun Sipiso-piso',
    kabupatenKota: 'Kab. Karo',
    kategori: 'Air Terjun',
    deskripsi:
        'Air terjun setinggi sekitar 120 meter di sisi utara Danau Toba yang menghadirkan gardu pandang luas dan jalur tangga menuju dasar lembah.',
    hargaTiket: 10000,
    ikon: Icons.waves,
    warna: Color(0xFF00796B),
    gambarAsset: 'assets/images/destinasi/piso-piso.jpg',
  ),
  Destinasi(
    id: 5,
    nama: 'Salib Kasih',
    kabupatenKota: 'Kab. Tapanuli Utara',
    kategori: 'Wisata Religi',
    deskripsi:
        'Monumen salib megah di puncak Bukit Siatas Barita, Tarutung, yang dikelilingi hutan pinus asri dengan panorama lembah Silindung dari ketinggian.',
    hargaTiket: 15000,
    ikon: Icons.landscape,
    warna: Color(0xFF5D4037),
    gambarAsset: 'assets/images/destinasi/salib-kasih.jpg',
  ),
  Destinasi(
    id: 6,
    nama: 'Gunung Sibayak',
    kabupatenKota: 'Kab. Karo',
    kategori: 'Pegunungan',
    deskripsi:
        'Gunung berapi aktif favorit pendaki pemula di Berastagi yang terkenal dengan kawah belerang berasap dan pemandangan matahari terbit spektakuler.',
    hargaTiket: 15000,
    ikon: Icons.terrain,
    warna: Color(0xFF8D4E2A),
    gambarAsset: 'assets/images/destinasi/sibayak.jpg',
  ),
];

Destinasi? cariDestinasi(int id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}

extension Rupiah on int {
  String get rupiah {
    final pola = RegExp(r'\B(?=(\d{3})+(?!\d))');
    return 'Rp${toString().replaceAllMapped(pola, (m) => '.')}';
  }
}
