import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

/// State manager (ChangeNotifier) yang mengelola pengambilan data produk dari
/// internet (REST API), penyimpanan state loading/error, serta filter data.
class ProductProvider with ChangeNotifier {
  // Menyimpan seluruh daftar produk mentah yang berhasil diunduh dari API.
  List<Product> _allProducts = [];

  // Penanda apakah proses request HTTP ke internet sedang berlangsung.
  bool _isLoading = false;

  // Menyimpan pesan error apabila request gagal atau koneksi bermasalah.
  String? _errorMessage;

  // State lokal untuk penyaringan (pencarian & kategori) di sisi client.
  String _searchQuery = '';
  String _selectedCategory = 'All';

  // Getter publik agar UI (HomeScreen) dapat membaca status terkini.
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;

  // Mengembalikan produk yang sudah difilter berdasarkan kategori & kata kunci pencarian.
  // Data yang difilter berasal dari _allProducts yang sudah diunduh dari internet.
  List<Product> get filteredProducts {
    return _allProducts.where((product) {
      final matchesCategory = _selectedCategory == 'All' ||
          product.category.toLowerCase() == _selectedCategory.toLowerCase();
      final matchesSearch = product.title
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  // [LANGKAH 5] Proses utama mengambil data produk dari internet (Fake Store API).
  // Dipanggil oleh HomeScreen di dalam initState() ([LANGKAH 4]).
  Future<void> fetchProducts() async {
    // [LANGKAH 5a] Mengaktifkan status loading dan membersihkan error lama,
    // lalu memanggil notifyListeners() agar HomeScreen langsung menampilkan
    // indikator loading (CircularProgressIndicator).
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // [LANGKAH 5b] Menyiapkan alamat URL endpoint API dan mengirim HTTP GET request
      // secara asynchronous (await) agar tidak memblokir thread UI.
      final url = Uri.parse('https://fakestoreapi.com/products');
      final response = await http.get(url);

      // [LANGKAH 6] Memeriksa respons server dan melakukan parsing JSON -> Model Dart.
      if (response.statusCode == 200) {
        // Mengubah teks JSON mentah (response.body) menjadi List<dynamic>.
        final List<dynamic> decodedData = json.decode(response.body);

        // Mengonversi setiap Map JSON di dalam list menjadi objek Product
        // menggunakan factory constructor Product.fromJson (lihat: lib/models/product_model.dart).
        _allProducts = decodedData.map((item) => Product.fromJson(item)).toList();
      } else {
        // Jika server merespons selain 200 OK (mis. 404/500), simpan pesan error.
        _errorMessage = 'Gagal memuat data. Kode status: ${response.statusCode}';
      }
    } catch (e) {
      // Menangkap error jaringan (mis. tidak ada internet, timeout, atau format JSON salah).
      _errorMessage = 'Terjadi kesalahan koneksi: $e';
    } finally {
      // [LANGKAH 7] Blok finally selalu dijalankan (baik sukses maupun gagal).
      // Mematikan status loading dan memanggil notifyListeners() agar HomeScreen
      // melakukan rebuild untuk menampilkan data produk atau pesan error.
      // Lanjut ke file: lib/screens/home_screen.dart ([LANGKAH 8]).
      _isLoading = false;
      notifyListeners();
    }
  }

  // Memperbarui kata kunci pencarian dan memicu rebuild UI agar hasil filter tampil.
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Memperbarui kategori terpilih dan memicu rebuild UI agar hasil filter tampil.
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}