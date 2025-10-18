import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:uts_amelia/model/model_pegawai.dart';

class PageEditPegawai extends StatefulWidget {
  final Datum pegawai;

  const PageEditPegawai({super.key, required this.pegawai});

  @override
  State<PageEditPegawai> createState() => _PageEditPegawaiState();
}

class _PageEditPegawaiState extends State<PageEditPegawai> {
  late TextEditingController _controllerName;
  late TextEditingController _controllerPosition;
  late TextEditingController _controllerPhone;
  late TextEditingController _controllerEmail;
  late TextEditingController _controllerAddress;

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // 🔹 Ganti IP sesuai dengan alamat server backend kamu
  final String _apiUrl = "http://10.164.194.111:8085/updatepegawai.php";

  @override
  void initState() {
    super.initState();
    _controllerName = TextEditingController(text: widget.pegawai.name);
    _controllerPosition = TextEditingController(text: widget.pegawai.position);
    _controllerPhone = TextEditingController(text: widget.pegawai.phone);
    _controllerEmail = TextEditingController(text: widget.pegawai.email);
    _controllerAddress = TextEditingController(text: widget.pegawai.address);
  }

  Future<void> _submitEditPegawai() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // ✅ Kirim data dalam format JSON ke API PHP
      final response = await http
          .post(
            Uri.parse(_apiUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'id': widget.pegawai.id,
              'name': _controllerName.text.trim(),
              'position': _controllerPosition.text.trim(),
              'phone': _controllerPhone.text.trim(),
              'email': _controllerEmail.text.trim(),
              'address': _controllerAddress.text.trim(),
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Server mengembalikan kode ${response.statusCode}');
      }

      final result = jsonDecode(response.body);
      final bool isSuccess = result['isSuccess'] == true;
      final String message = result['message'] ?? 'Tidak ada pesan dari server';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isSuccess ? Colors.green : Colors.redAccent,
        ),
      );

      if (isSuccess && mounted) {
        Navigator.pop(context, true); // ⬅️ Kembali ke daftar dan refresh
      }
    } on Exception catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Terjadi kesalahan: ${e.toString()}'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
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
        title: Text("Edit Pegawai: ${widget.pegawai.name}"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "ID Pegawai: ${widget.pegawai.id}",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              _buildTextField(
                controller: _controllerName,
                label: "Nama Pegawai",
                icon: Icons.person,
              ),
              const SizedBox(height: 15),

              _buildTextField(
                controller: _controllerPosition,
                label: "Jabatan / Posisi",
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
                icon: Icons.location_on,
                maxLines: 3,
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: _isLoading ? null : _submitEditPegawai,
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
                        "SIMPAN PERUBAHAN",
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
        border: const OutlineInputBorder(),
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
