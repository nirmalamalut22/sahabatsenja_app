import 'package:flutter/material.dart';

class NotifikasiPage extends StatefulWidget {
  const NotifikasiPage({super.key});

  @override
  State<NotifikasiPage> createState() => _NotifikasiPageState();
}

class _NotifikasiPageState extends State<NotifikasiPage> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Pemberian Obat Budi Santoso',
      'message': 'Waktunya memberikan obat hipertensi kepada Budi Santoso',
      'time': '5 menit lalu',
      'icon': Icons.medication_rounded,
      'color': Color(0xFF8B4513),
      'read': false,
      'type': 'obat'
    },
    {
      'title': 'Jadwal Senam Pagi',
      'message': 'Sesi senam pagi untuk lansia akan dimulai 15 menit lagi',
      'time': '1 jam lalu',
      'icon': Icons.fitness_center_rounded,
      'color': Color(0xFFA0522D),
      'read': false,
      'type': 'jadwal'
    },
    // ... data notifikasi lainnya tetap sama
  ];

  void _markAsRead(int index) {
    setState(() {
      _notifications[index]['read'] = true;
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification['read'] = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Semua notifikasi telah dibaca'),
        backgroundColor: Color(0xFF8B4513),
      ),
    );
  }

  void _clearAllNotifications() {
    setState(() {
      _notifications.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Semua notifikasi telah dihapus'),
        backgroundColor: Color(0xFF8B4513),
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'obat':
        return const Color(0xFF8B4513);
      case 'jadwal':
        return const Color(0xFFA0522D);
      case 'kesehatan':
        return const Color(0xFFD2691E);
      case 'aktivitas':
        return const Color(0xFFDEB887);
      case 'laporan':
        return const Color(0xFF5D4037);
      default:
        return const Color(0xFF8B4513);
    }
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'obat':
        return 'Obat';
      case 'jadwal':
        return 'Jadwal';
      case 'kesehatan':
        return 'Kesehatan';
      case 'aktivitas':
        return 'Aktivitas';
      case 'laporan':
        return 'Laporan';
      default:
        return 'Umum';
    }
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n['read']).length;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF0E6),
      appBar: AppBar(
        title: const Text(
          'Notifikasi',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5D4037),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF5D4037),
        elevation: 0,
        actions: [
          if (unreadCount > 0)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: GestureDetector(
                onTap: _markAllAsRead,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF8B4513),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Tandai Semua Dibaca', // DIUBAH: hapus interpolasi string
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Header Info
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8B4513).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.notifications_active_rounded,
                    color: const Color(0xFF8B4513),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Anda memiliki $unreadCount notifikasi belum dibaca', // DIUBAH: perbaiki string
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF5D4037),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Terus pantau aktivitas dan jadwal lansia',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Daftar Notifikasi
          Expanded(
            child: _notifications.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.notifications_off_rounded, size: 80, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Tidak ada notifikasi',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Semua notifikasi sudah dibaca',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _notifications.length,
                    itemBuilder: (context, index) {
                      final notification = _notifications[index];
                      return _buildNotificationCard(notification, index);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // PERBAIKAN: Pastikan function _buildNotificationCard ada dan benar
  Widget _buildNotificationCard(Map<String, dynamic> notification, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: notification['read'] 
              ? null 
              : Border.all(
                  color: const Color(0xFF8B4513),
                  width: 2,
                ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: notification['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(notification['icon'], color: notification['color'], size: 24),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      notification['title'],
                      style: TextStyle(
                        fontWeight: notification['read'] ? FontWeight.normal : FontWeight.bold,
                        color: const Color(0xFF5D4037),
                        fontSize: 15,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getTypeColor(notification['type']).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _getTypeLabel(notification['type']),
                      style: TextStyle(
                        color: _getTypeColor(notification['type']),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                notification['message'],
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  notification['time'],
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
                if (!notification['read'])
                  GestureDetector(
                    onTap: () => _markAsRead(index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B4513).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text( // DIUBAH: hapus interpolasi string
                        'Tandai Dibaca',
                        style: TextStyle(
                          color: Color(0xFF8B4513),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          onTap: () {
            _markAsRead(index);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Membuka: ${notification['title']}'),
                backgroundColor: const Color(0xFF8B4513),
              ),
            );
          },
        ),
      ),
    );
  }
}