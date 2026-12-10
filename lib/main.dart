import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'screens/home_screen.dart';

// ============================================================================
// RINGKASAN ALUR PENGAMBILAN DATA DARI INTERNET & MENAMPILKANNYA KE UI:
// 1. main.dart             -> [LANGKAH 1-3] Menjalankan app, mendaftarkan ProductProvider,
//                             dan membuka HomeScreen.
// 2. home_screen.dart      -> [LANGKAH 4] initState() memanggil ProductProvider.fetchProducts().
// 3. product_provider.dart -> [LANGKAH 5-7] Mengirim HTTP GET ke Fake Store API,
//                             parsing JSON, lalu memanggil notifyListeners().
// 4. product_model.dart    -> [LANGKAH 6] Mengubah data JSON menjadi objek Product & Rating.
// 5. home_screen.dart      -> [LANGKAH 8-9] UI otomatis rebuild & menampilkan loading,
//                             error, atau GridView produk beserta Image.network.
// 6. detail_screen.dart    -> [LANGKAH 10] Menampilkan detail lengkap produk terpilih.
// ============================================================================

void voidMain() => runApp(const MyApp());

// [LANGKAH 1] Titik masuk utama (entry point) aplikasi Flutter.
// Memanggil runApp() untuk merender widget root MyApp ke layar.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const darkBlue = Color(0xFF0D47A1);

    // [LANGKAH 2] Mendaftarkan State Management (Provider) di level root aplikasi.
    // MultiProvider membungkus MaterialApp agar seluruh halaman di bawahnya
    // dapat mengakses state & fungsi dari ProductProvider maupun CartProvider.
    return MultiProvider(
      providers: [
        // Menyediakan instance ProductProvider yang bertugas mengambil data
        // produk dari internet (API) dan memberi tahu UI saat data berubah.
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Navy Store',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: darkBlue,
            primary: darkBlue,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: darkBlue,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          scaffoldBackgroundColor: const Color(0xFFF4F6F9),
        ),
        // [LANGKAH 3] Menetapkan HomeScreen sebagai halaman pertama yang dibuka.
        // Lanjut ke file: lib/screens/home_screen.dart ([LANGKAH 4]).
        home: const HomeScreen(),
      ),
    );
  }
}