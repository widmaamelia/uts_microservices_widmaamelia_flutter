import 'package:flutter/material.dart';
import 'package:uts_amelia/model/model_pegawai.dart';

class PageDetailPegawai extends StatelessWidget {
  final Datum pegawai;

  const PageDetailPegawai({super.key, required this.pegawai});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          pegawai.name.isNotEmpty ? pegawai.name : 'Detail Pegawai',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar lingkaran dengan inisial nama
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.blueAccent,
                child: Text(
                  pegawai.name.isNotEmpty ? pegawai.name[0].toUpperCase() : '?',
                  style: const TextStyle(color: Colors.white, fontSize: 30),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Nama
            Center(
              child: Text(
                pegawai.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Detail data pegawai
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailItem(Icons.badge, "ID Pegawai", pegawai.id),
                    const Divider(),
                    _buildDetailItem(Icons.work, "Jabatan", pegawai.position),
                    const Divider(),
                    _buildDetailItem(Icons.phone, "Nomor Telepon", pegawai.phone),
                    const Divider(),
                    _buildDetailItem(Icons.email, "Email", pegawai.email),
                    const Divider(),
                    _buildDetailItem(Icons.home, "Alamat", pegawai.address),
                    const Divider(),
                    _buildDetailItem(Icons.calendar_today, "Dibuat", pegawai.createdAt.toString()),
                    const Divider(),
                    _buildDetailItem(Icons.update, "Diperbarui", pegawai.updatedAt.toString()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk menampilkan item detail
  Widget _buildDetailItem(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blueAccent),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
