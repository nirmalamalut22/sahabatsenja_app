import 'package:flutter/material.dart';
import 'logout.dart';
import 'notifikasi.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF0E6),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // Header Profil
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF8B4513), Color(0xFFA0522D)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8B4513).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: const Icon(Icons.person_rounded, size: 50, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Perawat Sahabat Senja',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'perawat@sahabatsenja.com',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Perawat Senior',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Informasi Pribadi
            _buildSectionHeader('Informasi Pribadi'),
            _buildInfoCard(
              Icons.person_outline_rounded,
              'Data Diri',
              'Lihat dan edit informasi pribadi',
              Icons.arrow_forward_ios_rounded,
              () {
                _showInfoDialog(context, 'Data Diri', [
                  'Nama: Perawat Sahabat Senja',
                  'Email: perawat@sahabatsenja.com',
                  'Jabatan: Perawat Senior',
                  'Bergabung: 1 Januari 2023',
                  'Spesialisasi: Geriatri',
                ]);
              },
            ),
            _buildInfoCard(
              Icons.phone_rounded,
              'Kontak',
              'Nomor telepon dan informasi kontak',
              Icons.arrow_forward_ios_rounded,
              () {
                _showInfoDialog(context, 'Kontak', [
                  'Telepon: +62 812-3456-7890',
                  'Email: perawat@sahabatsenja.com',
                  'Alamat: Panti Jompo Sahabat Senja',
                  'Jam Kerja: 08:00 - 16:00',
                ]);
              },
            ),

            const SizedBox(height: 24),

            // Pengaturan
            _buildSectionHeader('Pengaturan'),
            _buildInfoCard(
              Icons.notifications_rounded,
              'Notifikasi',
              'Kelola pengaturan notifikasi',
              Icons.arrow_forward_ios_rounded,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NotifikasiPage()),
                );
              },
            ),
            _buildInfoCard(
              Icons.security_rounded,
              'Privasi & Keamanan',
              'Pengaturan privasi dan keamanan akun',
              Icons.arrow_forward_ios_rounded,
              () {
                _showInfoDialog(context, 'Privasi & Keamanan', [
                  'Akun terverifikasi',
                  'Kata sandi terenkripsi',
                  'Akses terbatas untuk data sensitif',
                  'Riwayat login dapat dilacak',
                ]);
              },
            ),
            _buildInfoCard(
              Icons.help_center_rounded,
              'Bantuan & Dukungan',
              'Pusat bantuan dan panduan',
              Icons.arrow_forward_ios_rounded,
              () {
                _showInfoDialog(context, 'Bantuan & Dukungan', [
                  'Panduan Penggunaan Aplikasi',
                  'Kontak Tim Support',
                  'FAQ - Pertanyaan Umum',
                  'Laporkan Masalah',
                ]);
              },
            ),

            const SizedBox(height: 24),

            // Akun
            _buildSectionHeader('Akun'),
            _buildInfoCard(
              Icons.info_rounded,
              'Tentang Aplikasi',
              'Versi dan informasi aplikasi',
              Icons.arrow_forward_ios_rounded,
              () {
                _showInfoDialog(context, 'Tentang Aplikasi', [
                  'Sahabat Senja v1.0.0',
                  'Sistem Manajemen Panti Jompo',
                  'Dikembangkan dengan ❤️',
                  '© 2024 Sahabat Senja',
                ]);
              },
            ),
            _buildInfoCard(
              Icons.logout_rounded,
              'Keluar',
              'Keluar dari akun Anda',
              Icons.arrow_forward_ios_rounded,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LogoutPage()),
                );
              },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF5D4037),
        ),
      ),
    );
  }

  // PERBAIKAN: Pastikan function _buildInfoCard ada dan parameternya benar
  Widget _buildInfoCard(IconData icon, String title, String subtitle, IconData trailingIcon, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF8B4513).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF8B4513), size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Color(0xFF5D4037),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
        trailing: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFF8B4513).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(trailingIcon, size: 16, color: const Color(0xFF8B4513)),
        ),
        onTap: onTap,
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, List<String> items) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: items.map((item) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('• $item'),
          )).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}