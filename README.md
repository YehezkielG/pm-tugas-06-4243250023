# Tugas Rutin 6 — Aplikasi Jelajah Wisata Sumatera Utara (Responsif & Multi-Screen)

## A. Identitas Mahasiswa
* **Nama:** Yehezkiel Haganta Tarigan
* **NIM:** 4243250023
* **Kelas:** PSIK 24C
* **Program Studi:** Ilmu Komputer, Jurusan Matematika
* **Fakultas / Universitas:** Fakultas Matematika dan Ilmu Pengetahuan Alam (FMIPA), Universitas Negeri Medan (UNIMED)
* **Nama Proyek:** `aplikasi_wisata_sumatera_utara`

---

## B. Ringkasan Arsitektur & Fitur
* **Model Data (`lib/data.dart`):** Mendefinisikan `Destinasi` dengan 6 destinasi wisata Sumatera Utara (*Danau Toba*, *Bukit Lawang*, *Merdeka Walk*, *Air Terjun Sipiso-piso*, *Salib Kasih*, dan *Gunung Sibayak*), lengkap dengan nama, kabupaten/kota, kategori, deskripsi, harga tiket/label `"Gratis"`, ikon & warna, serta aset gambar lokal (`gambarAsset`) dengan *fallback* ikon.
* **Navigasi Multi-Screen & Adaptif (`lib/main.dart`):** Menggunakan `go_router` (`StatefulShellRoute.indexedStack`) dengan rute `/` (daftar destinasi), `/destinasi/:id` (detail destinasi dengan penanganan ID tidak dikenal), dan `/tentang` (tentang aplikasi). Menggunakan `NavigationBar` pada lebar `< 840 dp` dan `NavigationRail` pada lebar `>= 840 dp` dengan tema Material 3 (`0xFF1A4B84`).
* **Halaman Daftar (`lib/halaman_daftar.dart`):** Menampilkan grid kartu destinasi dengan `LayoutBuilder` (2 kolom pada `< 600 dp`, 3 kolom pada `600–839 dp`, dan 4 kolom pada `>= 840 dp`) serta `Stack` untuk label kategori di atas foto destinasi.
* **Halaman Detail & Tentang (`lib/halaman_detail.dart`, `lib/halaman_tentang.dart`):** Halaman detail menyesuaikan susunan vertikal di layar sempit (`< 700 dp`) dan berdampingan di layar lebar (`>= 700 dp`) dengan `Stack` untuk kategori dan lokasi di atas gambar; halaman tentang menampilkan header `Stack` dan kartu informasi aplikasi.

---

### Tangkapan Layar (Ponsel & Tablet / Layar Lebar)

#### Ponsel — Halaman Daftar
![Ponsel Halaman Daftar](assets/images/phone_list.png)

#### Ponsel — Halaman Detail
![Ponsel Halaman Detail](assets/images/phone_detail.png)

#### Tablet / Layar Lebar — Halaman Daftar
![Tablet Halaman Daftar](assets/images/tablet_list.png)

#### Tablet / Layar Lebar — Halaman Detail
![Tablet Halaman Detail](assets/images/tablet_detail.png)

---

## C. Keputusan Desain Responsif

Aplikasi Jelajah Wisata Sumatera Utara menerapkan batas lebar Material Design 3 untuk menyesuaikan antarmuka dari layar ponsel 360 dp hingga layar lebar 1280 dp. Batas 600 dp dan 840 dp digunakan pada grid daftar destinasi, batas 840 dp mengatur perpindahan navigasi utama, serta batas 700 dp menentukan susunan konten halaman detail.

`MediaQuery.sizeOf(context)` dipilih pada `KerangkaNavigasi` karena keputusan navigasi berada pada tingkat aplikasi dan bergantung pada lebar keseluruhan jendela. Ketika lebar layar di bawah 840 dp, aplikasi menampilkan `NavigationBar` di bagian bawah agar nyaman dijangkau ibu jari pada ponsel. Sebaliknya, pada lebar 840 dp ke atas, navigasi beralih ke `NavigationRail` di sisi kiri sehingga ruang horizontal layar tablet dan browser desktop dimanfaatkan lebih optimal.

Sementara itu, `LayoutBuilder` digunakan pada `HalamanDaftarDestinasi` dan `HalamanDetailDestinasi` karena keduanya memerlukan batasan ruang wadah lokal setelah dikurangi area navigasi. Pada halaman daftar, `LayoutBuilder` membagi grid menjadi 2 kolom (< 600 dp), 3 kolom (600–839 dp), dan 4 kolom (≥ 840 dp). Pada halaman detail, susunan berubah dari vertikal (< 700 dp) menjadi berdampingan (≥ 700 dp) dengan `Expanded` dan `TextOverflow.ellipsis` agar bebas overflow.

---

## D. Cara Menjalankan di Browser

```bash
flutter pub get
flutter run -d chrome
```

Untuk pemeriksaan kode dan pengujian:

```bash
flutter analyze
flutter test
```

---

## E. Pernyataan Penggunaan AI
Asisten AI digunakan sebagai alat bantu untuk menulis pengujian widget, serta menyusun dokumentasi README. Pengujian di browser dan verifikasi hasil akhir dilakukan langsung oleh mahasiswa(saya).