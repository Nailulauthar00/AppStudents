import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'form_screen.dart';
import 'profile_screen.dart';
import 'detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Rekan Data Mahasiswa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 70, 13, 13)),
        useMaterial3: true,
      ),
      home: const MainHome(),
    );
  }
}

class MainHome extends StatefulWidget {
  const MainHome({super.key});

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  int _selectedIndex = 0;

  List<Map<String, String>> _daftarMahasiswa = [
    {'nama': 'Nailul Authar', 'nim': '223105111014', 'email': 'agus.salim@example.com', 'jurusan': 'Teknik Informatika','telepon': '081234567890'},
    {'nama': 'Agus Salim', 'nim': '23105111015', 'email': 'agussalim@example.com', 'jurusan': 'Teknik Informatika','telepon': '081234567891'},
    {'nama': 'almudhatsir', 'nim': '23105111016', 'email': 'almudhatsir.kusyai@example.com', 'jurusan': 'Teknik Informatika','telepon': '081234567892'},
    {'nama': 'havizd', 'nim': '23105111017', 'email': 'havizd@example.com', 'jurusan': 'Teknik Informatika','telepon': '081234567893'},
    {'nama': 'Imam Ariki', 'nim': '23105111018', 'email': 'imam.ariki@example.com', 'jurusan': 'Teknik Informatika','telepon': '081234567894'},
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      HomeScreen(
        daftarMahasiswa: _daftarMahasiswa,
        onTapMahasiswa: (data) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailScreen(data: data),
            ),
          );
        },
      ),
      FormScreen(
        onSave: (newData) {
          setState(() {
            _daftarMahasiswa.add(newData);
          });
        },
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color.fromARGB(255, 3, 4, 4),
        unselectedItemColor: const Color.fromARGB(255, 100, 13, 13),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.edit_note), label: 'Daftar'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}