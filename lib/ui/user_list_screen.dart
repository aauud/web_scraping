import 'package:flutter/material.dart';
import '/models/user_model.dart';
import '/service/user_api_services.dart';

class UserListScreen extends StatefulWidget { // pastikan StatefulWidget meng-import dari material.dart
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  Future<List<User>>? usersFuture; // inisialisasi variabel untuk menggunakan method API 'fetchUsers()'
                  //^ tanda tanya berarti nullable
                  // kalau tidak ingin nullable, perlu dibuat menjadi variabel 'late'
  @override
  void initState() { // untuk performa; biasa digunakan untuk memanggil controller/fungsi yang cukup dipanggil 1 kali di awal
    super.initState();
    usersFuture = UserAPIService.fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pengguna API'),
        backgroundColor: Colors.red[100],
      ),
      backgroundColor: Colors.red[50], // untuk memperjelas saat berada di halaman ini
      body: FutureBuilder<List<User>> ( // dibuat "Future" agar selama pengambilan dan penampilan data, dapat menyesuaikan tampilan yang dimunculkan secara async
        future: usersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {  // jika dalam status menunggu
            return const Center(child: CircularProgressIndicator());  // menampilkan indikator loading
          } else if (snapshot.hasError) {                             // jika terjadi sebuah error
            return Center(child: Text('Error: ${snapshot.error}'));   // memunculkan pesan error sesuai snapshot
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {   // jika datanya kosong
            return const Center(child: Text('Tidak ada data'));       // memunculkan pesan tidak ada data
          } else { // jika data ada sebagaimana mestinya
            final users = snapshot.data!;
            return ListView.builder( // ListView yang menampilkan daftar data menggunakan Card dan ListTile
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(user.name[0])),
                    title: Text(user.name),
                    subtitle: Text(user.email),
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