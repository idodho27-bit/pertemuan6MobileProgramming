import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/beranda_page.dart';

import 'package:flutter_application_1/Pertemuan 5/list_page.dart';
import 'package:flutter_application_1/pertemuan%206/dashboard.dart';
import 'package:flutter_application_1/pertemuan%206/pertemuan/pertemuan6.dart';
import 'package:flutter_application_1/pertemuan%206/profile.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Daftar halaman yang akan ditampilkan
  List<Widget> _page = [
    BerandaPage(),
    ProfilePage(),
    ListPage(),
    DashboardPage(),
  ];

  // Indeks halaman aktif saat ini
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        // Menampilkan halaman berdasarkan indeks saat ini
        body: _page[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          // Fungsi untuk mengubah status halaman saat ikon diklik
          onTap: (i) => setState(() => currentPage = i),
          items: [
            /// Item Beranda
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("Beranda"),
              selectedColor: Colors.blue,
            ),

            /// Item Profile
            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("Profile"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: const Text("List"),
              selectedColor: Colors.blue,
            ),

            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: const Text("List"),
              selectedColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}
