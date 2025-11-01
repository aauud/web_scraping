import 'package:flutter/material.dart';
import '/models/university_model.dart';
import '/service/university_api_services.dart';

class UniversityListScreen extends StatefulWidget { // pastikan StatefulWidget meng-import dari material.dart
  const UniversityListScreen({super.key});

  @override
  State<UniversityListScreen> createState() => _UniversityListScreenState();
}

class _UniversityListScreenState extends State<UniversityListScreen> {
  Future<List<University>>? universityFuture;

  @override
  void initState() {
    super.initState();
    universityFuture = UniversityAPIService.fetchUniversity();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Universitas')),
      // backgroundColor: Colors.red[100], // untuk memperjelas saat berada di halaman ini
      body: FutureBuilder<List<University>> (
        future: universityFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Tidak ada data'));
          } else {
            final universities = snapshot.data!;
            return ListView.builder(
              itemCount: universities.length,
              itemBuilder: (context, index) {
                final university = universities[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(university.name[0])),
                    title: Text(university.name),
                    subtitle: Text(university.country),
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