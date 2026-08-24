import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFFBF3FA),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Judul halaman
                const Text(
                  'Profil Siswa',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                // Bagian tengah: foto, ikon, nama, kelas, sekolah
                Center(
                  child: Column(
                    children: [
                      // 1. CircleAvatar untuk foto profil
                      const CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.orange,
                        backgroundImage: AssetImage('web/fotodiri.png'),
                        // Ganti dengan foto Anda sendiri di folder assets
                      ),
                      const SizedBox(height: 12),

                      // 2. Icon
                      const Icon(
                        Icons.person,
                        size: 28,
                        color: Colors.black87,
                      ),
                      const SizedBox(height: 8),

                      // 3. Nama Lengkap
                      const Text(
                        'Tsabitah Qurrata Ayun', // Ganti dengan nama Anda
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // 4. Kelas
                      const Text(
                        'XII RPL B', // Ganti dengan kelas Anda
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 6),

                      // 5. Nama Sekolah
                      const Text(
                        'SMK Negeri 5 Suraakrta', // Ganti dengan nama sekolah Anda
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // 6. Form Kesan dan Pesan
                const Text(
                  'Kesan dan Pesan',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Masukkan kesan dan pesan Anda',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // 7. Button
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      // Aksi ketika tombol Kirim ditekan
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text('Kirim'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}