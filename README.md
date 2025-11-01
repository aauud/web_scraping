# Tugas Mobile Programming

Bangun aplikasi Flutter dengan ketentuan:
- Mengambil data dari beberapa API publik (contoh: berita, pengguna, cuaca, produk, dll) --> program menggunakan daftar pengguna, produk, dan universitas
- Menampilkan data tersebut dalam ListView atau GridView.
- Menampilkan indikator loading dan pesan error. --> terjadi di bagian 'snapshot' dalam file UI dengan nama "list_screen"
- Menyusun struktur project modular (Model - Service - UI)

Contoh API:
- Daftar Pengguna: https://jsonplaceholder.typicode.com/users --> digunakan dalam program
- Berita Terkini: https://newsapi.org/v2/top-headlines
- Informasi Cuaca: https://api.openweathermap.org
- Daftar Universitas Dunia: http://universities.hipolabs.com/search --> digunakan dalam program
- Daftar Negara: https://restcountries.com/v3.1/all
- Produk Online: https://fakestoreapi.com/products --> digunakan dalam program

## Alur Pembuatan Program

Pembuatan program banyak menggunakan kembali kode materi kuliah pertemuan 11 tentang menarik data dari URL.
Secara alur, berjalan sebagai berikut:
1. dalam 'pubspec.yaml', tambahkan dependency "http: ^1.2.0".
2. mulai membuat directory 'models' untuk mapping data ke aplikasi kita.
3. buatkan file 'user_model.dart' dalam directory 'models'.
4. buatkan class User dengan atribut, constructor, dan methods-nya. Methods mengubah bentuk JSON ke bentuk data model kita
5. membuat directory 'service'.
6. membuat 'user_api_services.dart' dalam directory 'service'.
7. membuat class 'UserAPIService' sebagai controller.
8. inisialisasi baseURL (dalam kasus ini dapat menggunakan "Contoh API" yang didaftarkan sebelumnya).
9. membuat method 'fetchUsers' dalam class 'UserAPIService' untuk mendapatkan data dari URL.
10. membuat directory 'ui' atau 'screens'.
11. membuat 'user_list_screen.dart' dalam directory 'ui'.
12. inisialisasi dan panggil variabel 'usersFuture' untuk menggunakan method 'fetchUsers' yang sudah dibuatkan sebelumnya.
13. membuat UI untuk menampilkan data dengan ListView.
14. lakukan yang serupa sebanyak jumlah daftar yang ingin ditampilkan (dalam program ini, menambahkan daftar produk dan universitas).