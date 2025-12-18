import 'package:flutter/material.dart';
import 'models/mahasiswa.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Flutter + Flask API',
      home: MahasiswaPage(),
    );
  }
}

class MahasiswaPage extends StatefulWidget {
  const MahasiswaPage({super.key});

  @override
  State<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends State<MahasiswaPage> {
  late Future<List<Mahasiswa>> mahasiswa;

  @override
  void initState() {
    super.initState();
    mahasiswa = ApiService.getMahasiswa();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Mahasiswa")),
      body: FutureBuilder<List<Mahasiswa>>(
        future: mahasiswa,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text("Gagal memuat data"));
          } else if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final mhs = snapshot.data![index];
                return ListTile(
                  title: Text(mhs.nama),
                  subtitle: Text(mhs.jurusan),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
