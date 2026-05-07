import 'package:flutter/material.dart';
// 1. Pastikan import ini mengarah ke file yang benar
import 'package:flutter_application_1/Pertemuan 5/pertemuan_page.dart';
//import 'package:flutter_application_1/page/profile_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  // 2. HAPUS baris _page = [ProfilePage(), ListPage()] di sini.
  // Navigasi Bottom Bar biasanya dikelola di main.dart, bukan di dalam ListPage.

  final List<Pertemuan> daftarPertemuan = [
    Pertemuan(title: 'Pertemuan 1', subtitle: 'Pengenalan Android'),
    Pertemuan(title: 'Pertemuan 2', subtitle: 'Widget & Button'),
    Pertemuan(title: 'Pertemuan 3', subtitle: 'Activity & Intent'),
    Pertemuan(title: 'Pertemuan 4', subtitle: 'Toast & AlertDialog'),
    Pertemuan(title: 'Pertemuan 5', subtitle: 'ListView'),
    Pertemuan(title: 'Pertemuan 6', subtitle: 'Checkbox'),
    Pertemuan(title: 'Pertemuan 7', subtitle: 'Radio Button'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 5"),
        backgroundColor: Colors.blueAccent,
        // Menghilangkan tombol back otomatis jika ini adalah halaman utama tab
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        itemCount: daftarPertemuan.length,
        itemBuilder: (context, index) {
          final data = daftarPertemuan[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.list, color: Colors.white),
              ),
              title: Text(
                data.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(data.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => PertemuanPage(pertemuan: data),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class Pertemuan {
  final String title;
  final String subtitle;

  Pertemuan({required this.title, required this.subtitle});
}
