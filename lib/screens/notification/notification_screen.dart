import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Data dummy untuk contoh urutan feed
    final List<Map<String, String>> notifications = [
      {"title": "Berita Baru dari NASA!", "time": "10 menit yang lalu"},
      {"title": "Peluncuran SpaceX Berhasil", "time": "2 jam yang lalu"},
      {"title": "Selamat datang di SpaceNews Core", "time": "1 hari yang lalu"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.notifications_active, color: Colors.white),
            ),
            title: Text(
              notifications[index]['title']!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(notifications[index]['time']!),
          );
        },
      ),
    );
  }
}
