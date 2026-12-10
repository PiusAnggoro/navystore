// [LANGKAH 6 - MODEL DATA]
// File ini mendefinisikan struktur data (model) untuk memetakan respons JSON
// dari Fake Store API menjadi objek Dart yang aman secara tipe (type-safe)
// sebelum disimpan di ProductProvider dan ditampilkan di UI.

/// Merepresentasikan objek bersarang "rating" pada setiap item JSON produk.
class Rating {
  final double rate;
  final int count;

  Rating({required this.rate, required this.count});

  /// Mengonversi Map JSON bagian 'rating' menjadi objek [Rating].
  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      // Dikonversi lewat `num` terlebih dahulu karena angka JSON bisa berupa int atau double.
      rate: (json['rate'] as num).toDouble(),
      count: json['count'] as int,
    );
  }
}

/// Merepresentasikan satu item produk dari respons JSON API.
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image; // Berisi URL gambar produk yang nanti dimuat lewat Image.network()
  final Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  /// [LANGKAH 6 - PARSING] Dipanggil di ProductProvider.fetchProducts()
  /// untuk mengubah tiap elemen Map JSON hasil json.decode() menjadi objek [Product].
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      category: json['category'] as String,
      image: json['image'] as String,
      rating: Rating.fromJson(json['rating'] as Map<String, dynamic>),
    );
  }
}