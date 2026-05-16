import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  final Function(Map<String, String>) onSave;

  const FormScreen({super.key, required this.onSave});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _emailController = TextEditingController();
  final _teleponController = TextEditingController();
  String? _selectedJurusan;

  final List<String> _jurusanList = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Manajemen Informatika',
    'Teknik Elektro',
    'Teknik Mesin',
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _teleponController.dispose();
    super.dispose();
  }

  void _simpanData() {
    if (_formKey.currentState!.validate()) {
      final newData = {
        'nama': _namaController.text,
        'nim': _nimController.text,
        'jurusan': _selectedJurusan ?? '',
        'email': _emailController.text,
        'telepon': _teleponController.text,
      };
      widget.onSave(newData);
      _resetForm();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data berhasil disimpan!')),
      );
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _namaController.clear();
    _nimController.clear();
    _emailController.clear();
    _teleponController.clear();
    _selectedJurusan = null;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    const fieldSpacing = 16.0; // jarak antar field

    return Scaffold(
      appBar: AppBar(title: const Text('📝 Pendaftaran Mahasiswa')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(_namaController, 'Nama Lengkap *', Icons.person),
              const SizedBox(height: fieldSpacing),

              _buildTextField(_nimController, 'NIM *', Icons.badge,
                  keyboardType: TextInputType.number),
              const SizedBox(height: fieldSpacing),

              _buildTextField(_emailController, 'Email *', Icons.email,
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: fieldSpacing),

              DropdownButtonFormField<String>(
                value: _selectedJurusan,
                decoration: const InputDecoration(
                  labelText: 'Jurusan *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school), // <-- ikon untuk jurusan
                ),
                items: _jurusanList
                    .map((j) => DropdownMenuItem(value: j, child: Text(j)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedJurusan = val),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Jurusan wajib dipilih' : null,
              ),
              const SizedBox(height: fieldSpacing),

              _buildTextField(_teleponController, 'No. Telepon', Icons.phone,
                  keyboardType: TextInputType.phone),
              const SizedBox(height: fieldSpacing + 8), // jarak ke tombol sedikit lebih besar

              ElevatedButton.icon(
                onPressed: _simpanData,
                icon: const Icon(Icons.save),
                label: const Text('Simpan Data'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      IconData icon,
      {TextInputType? keyboardType}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: (val) {
        if (val == null || val.isEmpty) return '$label wajib diisi';
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }
}