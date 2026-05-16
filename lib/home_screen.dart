import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> daftarMahasiswa;
  final Function(Map<String, String>) onTapMahasiswa;

  const HomeScreen({
    super.key,
    required this.daftarMahasiswa,
    required this.onTapMahasiswa,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎓 AUTHARApp', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Statistik
            const Text('Ringkasan Data', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // Kartu Statistik
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    label: 'Total Mahasiswa',
                    value: '${daftarMahasiswa.length}',
                    icon: Icons.groups,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    label: 'Status Aktif',
                    value: '5', // bisa dikembangkan sesuai logika
                    icon: Icons.check_circle,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Daftar Mahasiswa
            const Text('Daftar Mahasiswa', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // List Mahasiswa
            Expanded(
              child: ListView.builder(
                itemCount: daftarMahasiswa.length,
                itemBuilder: (context, index) {
                  final mhs = daftarMahasiswa[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: _avatarColor(index),
                        child: Text(
                          mhs['nama']![0],
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(mhs['nama']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('NIM: ${mhs['nim']} · ${mhs['jurusan']}'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                      onTap: () => onTapMahasiswa(mhs), // Navigasi ke DetailScreen
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Kartu Statistik
  Widget _buildStatCard({required String label, required String value, required IconData icon, required Color color}) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  // Fungsi untuk warna avatar berganti
  Color _avatarColor(int index) {
    final colors = [Colors.blue, const Color.fromARGB(255, 119, 115, 107),];
    return colors[index % colors.length];
  }
}