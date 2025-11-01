// menyimpan data hasil mapping kita

class Product {
  // deklarasi atribut dari data yang akan digunakan dalam aplikasi
  final int id;
  final String title;
  final double price;
  final String description;

  // constructor class
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
  });

  // method mengubah bentuk JSON ke dalam format model
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      description: json['description'],
    );
  }

}