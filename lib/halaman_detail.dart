import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';

/// Halaman detail destinasi wisata dengan layout adaptif (vertikal vs berdampingan)
/// serta penanganan halaman tidak ditemukan untuk ID yang tidak dikenal.
class HalamanDetailDestinasi extends StatelessWidget {
  const HalamanDetailDestinasi({super.key, required this.destinasi});

  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    final d = destinasi;
    if (d == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Destinasi Tidak Ditemukan')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_off_outlined, size: 64),
                const SizedBox(height: 12),
                const Text(
                  'Destinasi dengan ID tersebut tidak ditemukan.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => context.go('/'),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Daftar Destinasi'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    final visualDestinasi = AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        children: [
          Positioned.fill(
            child: Hero(
              tag: 'destinasi-${d.id}',
              child: d.gambarAsset != null && d.gambarAsset!.isNotEmpty
                  ? Image.asset(
                      d.gambarAsset!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => ColoredBox(
                        color: d.warna.withValues(alpha: 0.16),
                        child: Center(
                          child: Icon(d.ikon, size: 120, color: d.warna),
                        ),
                      ),
                    )
                  : ColoredBox(
                      color: d.warna.withValues(alpha: 0.16),
                      child: Center(
                        child: Icon(d.ikon, size: 120, color: d.warna),
                      ),
                    ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    skema.scrim.withValues(alpha: 0.12),
                    skema.scrim.withValues(alpha: 0.45),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 14,
            right: 14,
            child: Chip(
              avatar: const Icon(Icons.label_outline, size: 18),
              label: Text(d.kategori),
            ),
          ),
          Positioned(
            bottom: 14,
            left: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: skema.secondaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.place,
                    size: 16,
                    color: skema.onSecondaryContainer,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    d.kabupatenKota,
                    style: teks.labelMedium?.copyWith(
                      color: skema.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    final infoDestinasi = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            d.nama,
            style: teks.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.map_outlined, size: 18, color: skema.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${d.kabupatenKota}, Sumatera Utara',
                  style: teks.titleSmall?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            color: skema.primaryContainer,
            elevation: 0,
            child: ListTile(
              leading: Icon(
                Icons.confirmation_number_outlined,
                color: skema.onPrimaryContainer,
              ),
              title: Text(
                'Harga Tiket Masuk',
                style: teks.labelMedium?.copyWith(
                  color: skema.onPrimaryContainer,
                ),
              ),
              subtitle: Text(
                d.labelTiket,
                style: teks.titleMedium?.copyWith(
                  color: skema.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Tentang Destinasi',
            style: teks.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(d.deskripsi, style: teks.bodyLarge),
          const SizedBox(height: 20),
          FilledButton.tonalIcon(
            onPressed: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text('${d.nama} ditambahkan ke rencana kunjungan'),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ),
                );
            },
            icon: const Icon(Icons.bookmark_add_outlined),
            label: const Text('Simpan Rencana Kunjungan'),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(d.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 700) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: visualDestinasi,
                    ),
                  ),
                ),
                Expanded(child: SingleChildScrollView(child: infoDestinasi)),
              ],
            );
          }

          return ListView(children: [visualDestinasi, infoDestinasi]);
        },
      ),
    );
  }
}
