import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, String> data;

  const DetailScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Mahasiswa'),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow('Nama', data['nama'] ?? ''),
                _buildDetailRow('NIM', data['nim'] ?? ''),
                _buildDetailRow('Jurusan', data['jurusan'] ?? ''),
                if (data['email'] != null && data['email']!.isNotEmpty)
                  _buildDetailRow('Email', data['email']!),
                if (data['telepon'] != null && data['telepon']!.isNotEmpty)
                  _buildDetailRow('Telepon', data['telepon']!),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 16, color: Colors.black),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}