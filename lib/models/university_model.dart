// menyimpan data hasil mapping kita
// variabel mengikuti beberapa field dari https://github.com/Hipo/university-domains-list
class University {
  // deklarasi atribut dari data yang akan digunakan dalam aplikasi
  final String country;
  final String name;

  // constructor class
  University({
    required this.country,
    required this.name,
  });

  // method mengubah bentuk JSON ke dalam format model
  factory University.fromJson(Map<String, dynamic> json) {
    return University(
      country: json['country'],
      name: json['name'],
    );
  }
}