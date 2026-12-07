import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aplikasi_wisata_sumatera_utara/halaman_detail.dart';
import 'package:aplikasi_wisata_sumatera_utara/main.dart';

void main() {
  testWidgets('Membuka detail destinasi dari halaman daftar', (tester) async {
    await tester.pumpWidget(const WisataSumutApp());
    await tester.pumpAndSettle();

    expect(find.text('Danau Toba'), findsOneWidget);

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();

    expect(find.text('Wisata Danau'), findsOneWidget);
    expect(find.text('Tentang Destinasi'), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('Navigasi adaptif: NavigationBar di ponsel dan NavigationRail di layar lebar', (
    tester,
  ) async {
    // Ukuran ponsel (360 x 800)
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const WisataSumutApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    // Ukuran layar lebar (1024 x 768)
    tester.view.physicalSize = const Size(1024, 768);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('ID destinasi tidak dikenal menampilkan halaman tidak ditemukan', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HalamanDetailDestinasi(destinasi: null)),
    );

    expect(find.text('Destinasi Tidak Ditemukan'), findsOneWidget);
    expect(
      find.text('Destinasi dengan ID tersebut tidak ditemukan.'),
      findsOneWidget,
    );
  });
}
