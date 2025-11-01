// menyimpan data hasil mapping kita

class User {
  // deklarasi atribut dari data yang akan digunakan dalam aplikasi
  final int id;
  final String name;
  final String email;
  final String phone;

  // constructor class
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  // method mengubah bentuk JSON ke dalam format model
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }

}