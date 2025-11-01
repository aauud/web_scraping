import 'package:flutter/material.dart';
import '/models/product_model.dart';
import '/service/product_api_services.dart';

class ProductListScreen extends StatefulWidget { // pastikan StatefulWidget meng-import dari material.dart
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  Future<List<Product>>? productsFuture;

  @override
  void initState() {
    super.initState();
    productsFuture = ProductAPIService.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
        backgroundColor: Colors.yellow[200],
      ),
      backgroundColor: Colors.yellow[100], // untuk memperjelas saat berada di halaman ini
      body: FutureBuilder<List<Product>> (
          future: productsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('Tidak ada data'));
            } else {
              final products = snapshot.data!;
              return ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      leading: CircleAvatar(child: Text(product.title[0])),
                      title: Text(product.title),
                      subtitle: Text('\$${product.price}'),
                    ),
                  );
                },
              );
            }
          }
      ),
    );
  }


}