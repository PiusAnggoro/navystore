# Navy Store App

Aplikasi e-commerce sederhana yang dikembangkan sebagai demo penerapan topik mata kuliah **Framework Mobile**. 
Aplikasi ini berfokus pada proses mengambil (*fetching*) data produk dari internet melalui REST API dan menerapkannya dalam tampilan antarmuka ponsel cerdas modern.

---

## 🚀 Teknologi yang Digunakan

- **Framework:** [Flutter](https://flutter.dev/) (mendukung platform Android, iOS, dan Web Mobile)
- **Bahasa Pemrograman:** [Dart](https://dart.dev/)
- **State Management:** [Provider](https://pub.dev/packages/provider)
- **HTTP Client:** [http](https://pub.dev/packages/http)
- **API Server:** [Fake Store API](https://fakestoreapi.com/) (`https://fakestoreapi.com/products`)

---

## 🛠️ Cara Instalasi di Android Studio

### Prasyarat

Sebelum memulai, pastikan perangkat Anda telah terpasang:
1. **Flutter SDK** (versi 3.x ke atas)
2. **Android Studio** lengkap dengan plugin **Flutter** dan **Dart**
3. **Android Emulator** atau Perangkat Fisik Android (dengan USB Debugging aktif)

### Langkah-Langkah Instalasi

1. **Clone / Unduh Repositori**
   ```bash
   git clone https://github.com/piusanggoro/navystore.git
   cd navystore
   ```

2. **Buka Proyek di Android Studio**
   - Buka Android Studio.
   - Pilih menu **Open** lalu pilih folder `navystore`.

3. **Unduh Dependensi (Pub Get)**
   - Jalankan perintah berikut pada terminal Android Studio:
     ```bash
     flutter pub get
     ```
   - Atau klik tombol **Get dependencies** pada banner bagian atas editor Android Studio.

4. **Jalankan Aplikasi**
   - Hubungkan emulator atau perangkat Android fisik.
   - Pilih target device pada toolbar Android Studio.
   - Klik tombol **Run** (ikon segitiga hijau) atau tekan shortcut `Shift + F10`.

---

## 🔄 Alur Proses (Work-Flow Kode Program)

Alur kerja aplikasi dalam mengambil data dari internet hingga menampilkannya kepada pengguna dapat digambarkan dalam urutan berikut:

```text
[HomeScreen / initState]
       │
       ▼
[ProductProvider.fetchProducts()]
       │
       ▼
[HTTP GET Req: https://fakestoreapi.com/products]
       │
       ▼
[Response Status Code 200 OK?]
 ├── Ya  ──► [json.decode() ──► Map ke Product.fromJson() ──► Simpan ke _allProducts]
 └── Tidak ──► [Set _errorMessage]
       │
       ▼
[notifyListeners()] ──► [HomeScreen Rebuild State]
       │
       ▼
[Filter Query & Kategori (filteredProducts)]
       │
       ▼
[Render GridView.builder Card Product]
```

### Penjelasan Detail Tiap Tahap:

1. **Inisialisasi Aplikasi (`lib/main.dart`)**
   - Aplikasi dibungkus dengan `MultiProvider` yang mendaftarkan `ProductProvider` dan `CartProvider` di tingkat paling atas (*root widget*).
   - Menjadikan state produk dan keranjang belanja dapat diakses secara global di seluruh screen.

2. **Trigger Pemanggilan Data (`lib/screens/home_screen.dart`)**
   - Saat `HomeScreen` pertama kali dimuat, fungsi `initState()` memanggil `fetchProducts()` dari `ProductProvider` via `Future.microtask()`.

3. **Pengambilan Data dari Internet (`lib/providers/product_provider.dart`)**
   - `ProductProvider` mengubah status `_isLoading = true` dan memanggil `notifyListeners()`.
   - Mengirim permintaan **HTTP GET** ke endpoint API `https://fakestoreapi.com/products` menggunakan paket `http`.

4. **Parsing JSON ke Model Data (`lib/models/product_model.dart`)**
   - Jika respons berstatus `200 OK`, string JSON diparsing menggunakan `json.decode(response.body)`.
   - Data list JSON diubah (*mapping*) menjadi objek model `Product` menggunakan *factory constructor* `Product.fromJson()`.

5. **Pengolahan & Filtering Data (`ProductProvider`)**
   - Data disimpan ke dalam list `_allProducts`.
   - Getter `filteredProducts` memfilter data secara dinamis berdasarkan kata kunci pencarian (`_searchQuery`) dan kategori yang dipilih (`_selectedCategory`).
   - `_isLoading` diubah kembali menjadi `false`, dan `notifyListeners()` dipanggil untuk memberitahukan widget pembaca (*listeners*).

6. **Visualisasi Data di UI (`HomeScreen`)**
   - `HomeScreen` menerima pembaruan status data.
   - Jika `isLoading` bernilai `true`, UI menampilkan `CircularProgressIndicator`.
   - Jika terjadi kesalahan, UI menampilkan pesan error `errorMessage`.
   - Jika berhasil, data produk dirender dalam bentuk grid 2 kolom (`GridView.builder`) menggunakan widget `Card`, menampilkan gambar (`Image.network`), judul, harga, dan rating produk.

---

## 🤝 Cara Berkontribusi (Contributing)

Kontribusi pada proyek open-source ini sangat diapresiasi. Jika Anda ingin berkontribusi, silakan ikuti panduan berikut:

### Pelaporan Bug atau Saran Fitur
1. Buka menu **Issues** pada repositori ini.
2. Klik tombol **New Issue**.
3. Jelaskan masalah atau ide fitur secara jelas, lengkap dengan langkah-langkah untuk mereproduksi bug jika ada.

### Pengiriman Pull Request (PR)
1. **Fork** repositori ini ke akun GitHub Anda.
2. Buat branch fitur/perbaikan baru:
   ```bash
   git checkout -b feature/nama-fitur-anda
   ```
3. Lakukan perubahan kode dan simpan dengan pesan commit yang jelas:
   ```bash
   git commit -m "Menambahkan fitur X"
   ```
4. Push branch ke repositori hasil fork Anda:
   ```bash
   git push origin feature/nama-fitur-anda
   ```
5. Buat **Pull Request** ke branch `main` repositori utama dan jelaskan perubahan yang Anda lakukan.

---

## 📜 Lisensi (License)

Proyek ini dilisensikan di bawah **[MIT License](LICENSE)**. Anda bebas menggunakan, mengubah, dan mendistribusikan ulang kode ini untuk keperluan pendidikan maupun komersial.
