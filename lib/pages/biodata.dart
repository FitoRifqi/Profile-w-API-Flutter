import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Biodatapage extends StatelessWidget {
  const Biodatapage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 55,
                backgroundImage: AssetImage('assets/images/fito.jpeg'),
              ),
            ),
            const SizedBox(height: 30),

            _buatBarisBiodata(Icons.badge, 'Nama', 'Fito Rifqi Dwi Fatoni'),
            _buatBarisBiodata(
              Icons.calendar_today,
              'Tempat & Tanggal Lahir',
              'Sidoarjo, 30 Juli 2005',
            ),
            _buatBarisBiodata(
              Icons.school,
              'Kampus',
              'Politeknik Elektronika Negeri Surabaya',
            ),
            _buatBarisBiodata(Icons.computer, 'Jurusan', 'Teknik Informatika'),
            _buatBarisBiodata(
              Icons.maps_home_work,
              'Alamat',
              'Kos As 19, Beringin, Lamongan, Lamongan',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buatBarisBiodata(IconData icon, String judul, String isi) {
    return Card(
      elevation: 2, // Memberikan efek bayangan
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue, size: 28),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    judul,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    isi,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
