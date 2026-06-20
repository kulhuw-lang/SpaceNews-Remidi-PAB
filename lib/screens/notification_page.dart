import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy untuk feed notifikasi
    final List<Map<String, String>> notifications = [
      {
        'title': 'Selamat Datang di SpaceNews!',
        'message': 'Aplikasi berita angkasa luar terbaik kini hadir di genggaman Anda.',
        'time': 'Baru saja',
      },
      {
        'title': 'Rekomendasi Berita',
        'message': 'Banyak berita baru dari NASA dan SpaceX hari ini. Cek di halaman utama!',
        'time': '2 jam yang lalu',
      },
      {
        'title': 'Fitur Baru Tersedia',
        'message': 'Sekarang Anda bisa menyimpan berita favorit untuk dibaca nanti.',
        'time': '1 hari yang lalu',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade100,
              child: Icon(Icons.notifications_active, color: Colors.blue.shade700),
            ),
            title: Text(notif['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(notif['message']!, style: const TextStyle(color: Colors.black87)),
                const SizedBox(height: 8),
                Text(notif['time']!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          );
        },
      ),
    );
  }
}