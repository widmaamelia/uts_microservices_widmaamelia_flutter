import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PageAddPegawai extends StatefulWidget {
  const PageAddPegawai({super.key});

  @override
  State<PageAddPegawai> createState() => _PageAddPegawaiState();
}

class _PageAddPegawaiState extends State<PageAddPegawai> {
  final TextEditingController _controllerName = TextEditingController();
  final TextEditingController _controllerPosition = TextEditingController();
  final TextEditingController _controllerPhone = TextEditingController();
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerAddress = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // 🔹 Ganti IP sesuai komputer server (backend PHP kamu)
  final String _apiUrl = "http://10.164.194.111:8085/createpegawai.php";

  Future<void> _submitAddPegawai() async {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);

    final name = _controllerName.text.trim();
    final position = _controllerPosition.text.trim();
    final phone = _controllerPhone.text.trim();
    final email = _controllerEmail.text.trim();
    final address = _controllerAddress.text.trim();

    try {
      final response = await http
          .post(
            Uri.parse(_apiUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'name': name,
              'position': position,
              'phone': phone,
              'email': email,
              'address': address,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Server mengembalikan kode ${response.statusCode}');
      }

      final result = jsonDecode(response.body);
      final isSuccess = result['isSuccess'] == true;
      final message = result['message'] ?? '';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message.isNotEmpty
                ? message
                : (isSuccess
                    ? 'Data berhasil ditambahkan.'
                    : 'Gagal menambahkan data.'),
          ),
          backgroundColor: isSuccess ? Colors.green : Colors.redAccent,
        ),
      );

      if (isSuccess && mounted) {
        Navigator.pop(context, true);
      }
    } on Exception catch (e) {
      _showError('Terjadi kesalahan: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  @override
  void dispose() {
    _controllerName.dispose();
    _controllerPosition.dispose();
    _controllerPhone.dispose();
    _controllerEmail.dispose();
    _controllerAddress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Data Pegawai"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTextField(
                controller: _controllerName,
                label: "Nama Pegawai",
                icon: Icons.person,
              ),
              const SizedBox(height: 15),
              _buildTextField(
                controller: _controllerPosition,
                label: "Jabatan",
                icon: Icons.work,
              ),
              const SizedBox(height: 15),
              _buildTextField(
                controller: _controllerPhone,
                label: "Nomor Telepon",
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 15),
              _buildTextField(
                controller: _controllerEmail,
                label: "Email",
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 15),
              _buildTextField(
                controller: _controllerAddress,
                label: "Alamat",
                icon: Icons.home,
                maxLines: 3,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _isLoading ? null : _submitAddPegawai,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        "SIMPAN DATA",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$label tidak boleh kosong.';
        }
        if (label == 'Email' &&
            !RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(value)) {
          return 'Format email tidak valid.';
        }
        if (label == 'Nomor Telepon' &&
            !RegExp(r'^[0-9]+$').hasMatch(value)) {
          return 'Nomor telepon harus berupa angka.';
        }
        return null;
      },
    );
  }
}
