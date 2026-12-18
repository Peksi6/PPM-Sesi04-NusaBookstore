import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:tugas_sesi_4/main.dart';
import 'package:tugas_sesi_4/providers/cart_provider.dart';
import 'package:tugas_sesi_4/providers/theme_provider.dart';

void main() {
  late CartProvider cartProvider;
  late ThemeProvider themeProvider;

  setUp(() {
    cartProvider = CartProvider();
    themeProvider = ThemeProvider();
  });

  tearDown(() {
    cartProvider.dispose();
    themeProvider.dispose();
  });

  Future<void> loadApp(WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<CartProvider>.value(value: cartProvider),
          ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ],
        child: const MyApp(),
      ),
    );

    await tester.pumpAndSettle();
  }

  testWidgets('Katalog buku berhasil ditampilkan', (tester) async {
    await loadApp(tester);

    expect(find.text('NusaBookstore'), findsOneWidget);
    expect(find.text('Katalog Buku'), findsOneWidget);
    expect(find.text('Dasar Pemrograman'), findsOneWidget);
    expect(find.text('Flutter Development'), findsOneWidget);
  });

  testWidgets('Tambah buku dan total harga keranjang', (tester) async {
    await loadApp(tester);

    final addButtons = find.text('Tambah ke Keranjang');

    await tester.tap(addButtons.first);
    await tester.pumpAndSettle();

    await tester.tap(addButtons.first);
    await tester.pumpAndSettle();

    await tester.tap(addButtons.at(1));
    await tester.pumpAndSettle();

    expect(cartProvider.totalItems, 3);
    expect(cartProvider.totalPrice, 270000);

    await tester.tap(find.byTooltip('Keranjang Belanja'));
    await tester.pumpAndSettle();

    expect(find.text('Keranjang Belanja'), findsOneWidget);
    expect(find.text('Rp270.000'), findsOneWidget);
    expect(find.text('3 buku'), findsOneWidget);
  });

  testWidgets('Light Mode dan Dark Mode berfungsi', (tester) async {
    await loadApp(tester);

    expect(themeProvider.isDarkMode, isFalse);

    await tester.tap(find.byTooltip('Ganti Tema'));
    await tester.pumpAndSettle();

    expect(themeProvider.isDarkMode, isTrue);
    expect(themeProvider.themeMode, ThemeMode.dark);

    await tester.tap(find.byTooltip('Ganti Tema'));
    await tester.pumpAndSettle();

    expect(themeProvider.isDarkMode, isFalse);
    expect(themeProvider.themeMode, ThemeMode.light);
  });

  testWidgets('Checkout berhasil dan keranjang kosong', (tester) async {
    await loadApp(tester);

    await tester.tap(find.text('Tambah ke Keranjang').first);

    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(cartProvider.totalItems, 1);
    expect(cartProvider.totalPrice, 75000);

    await tester.tap(find.byTooltip('Keranjang Belanja'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Checkout / Bayar'));
    await tester.pumpAndSettle();

    expect(cartProvider.totalItems, 0);
    expect(cartProvider.totalPrice, 0);

    expect(find.text('Keranjang masih kosong'), findsOneWidget);

    expect(find.textContaining('Checkout berhasil'), findsOneWidget);
  });
}
