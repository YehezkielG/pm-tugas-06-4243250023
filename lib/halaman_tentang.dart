import 'package:material_ui/material_ui.dart';

/// Halaman informasi aplikasi Jelajah Wisata Sumatera Utara.
class HalamanTentangSumut extends StatelessWidget {
  const HalamanTentangSumut({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tentang Aplikasi',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 210,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(color: skema.primaryContainer),
                ),
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.4,
                    child: Image.asset(
                      'assets/images/logo.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.landscape,
                        size: 120,
                        color: skema.primary.withValues(alpha: 0.25),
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
                          skema.primaryContainer.withValues(alpha: 0.2),
                          skema.primaryContainer.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jelajah Wisata Sumatera Utara',
                        style: teks.headlineSmall?.copyWith(
                          color: skema.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Panduan destinasi unggulan dengan layout responsif',
                        style: teks.bodyMedium?.copyWith(
                          color: skema.onPrimaryContainer,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.map_outlined),
                    title: Text('Cakupan Wilayah'),
                    subtitle: Text(
                      'Medan, Karo, Langkat, Simalungun, dan Tapanuli Utara',
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.devices_outlined),
                    title: Text('Desain Responsif'),
                    subtitle: Text(
                      'Adaptif mulai dari layar ponsel (360 dp) hingga tablet & browser desktop (1280 dp)',
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text('Pengembang'),
                    subtitle: Text(
                      'Yehezkiel Haganta Tarigan — NIM 4243250023 (PSIK 24C)',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
