import 'dart:convert';

import 'package:http/http.dart' as http; // menggunakan alias http

import '/models/product_model.dart';

class ProductAPIService {

  // deklarasi URL sambungan API
  static const String baseURL = 'https://fakestoreapi.com/';

  // method mendapatkan data dari URL
  // menggunakan Future untuk mendapatkan data async berdasarkan proses data di luar aplikasi
  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('$baseURL/products')); // mendapatkan data dari http-nya. Selain "$baseURL", harus menyesuaikan link yang digunakan

    if (response.statusCode == 200) { // kalau berhasil response, body dari JSON akan di-map ke bentuk model kita menggunakan "fromJson" yang diubah dengan "toList"
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((item) => Product.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mengambil data produk');
    }
  }
}