// tujuan dari home page adalah untuk menggabungkan daftar hasil penarikan data
// melalui tombol navigasi, di mana setiap layarnya diberikan angka index dan
// akan tampil jika index tersebut sedang aktif/terpilih
import 'package:flutter/material.dart';
import 'university_list_screen.dart';
import 'product_list_screen.dart';
import 'user_list_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int _selectedIndex = 0; // untuk 'kode' index screen saat ingin navigasi ke layar lain

  @override
  Widget build(BuildContext context) {
    // layar-layar yang nanti dapat ditampilkan
    final screens = [
      const UserListScreen(),
      const ProductListScreen(),
      const UniversityListScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tombol Navigasi'),
        backgroundColor: Colors.blue[50],
        centerTitle: true,
      ),

      // tombol-tombol untuk pindah ke layar list lain
      body:
        Column(
        children: [
          Padding(  // menentukan index screen
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSelectButton(0, 'Pengguna'),
                const SizedBox(width: 10),
                _buildSelectButton(1, 'Produk'),
                const SizedBox(width: 10),
                _buildSelectButton(2, 'Universitas'),
              ],
            ),
          ),
          Expanded(child: screens[_selectedIndex]), // menampilkan screen yang indexnya sudah terpilih di Padding
        ],
      ),
    );
  }

  Widget _buildSelectButton(int index, String selected) {
    final isSelected = _selectedIndex == index; // harus menggunakan 'index' karena 'isSelected' membutuhkan bool static

    Color? currScreen;
    if (selected == 'Pengguna') {
      currScreen = Colors.red[100];
    } else if (selected == 'Produk') {
      currScreen = Colors.yellow[100];
    } else {
      currScreen = Colors.grey; // tes 'Universitas' menggunakan hasil "else"
    }

    return ElevatedButton(
      onPressed: () => setState(() => _selectedIndex = index),
      style: ElevatedButton.styleFrom(
        // tombol "aktif" akan menggunakan warna tombol sesuai 'currScreen'
        backgroundColor: isSelected ? currScreen : Colors.grey[300],
      ),
      child: Text(selected),
    );
  }
}