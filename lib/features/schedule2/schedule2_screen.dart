import 'package:flutter/material.dart';
import 'package:yemen_old_history/features/schedule2/details/details_maeen.dart';
import 'package:yemen_old_history/features/schedule2/details/details_saba.dart';
import 'package:yemen_old_history/features/schedule2/details/details_sayoon.dart';
import '../details/details_saba.dart';
import '../details/details_maeen.dart';
import '../details/details_sayoon.dart';

class Schedule2Screen extends StatelessWidget {
  const Schedule2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    // ️ قائمة الممالك
    final List<Map<String, dynamic>> kingdoms = [
      {
        'name': 'مملكة سبأ',
        'image': 'assets/images/saba.jpg',
        'page': const DetailsSaba(),
      },
      {
        'name': 'مملكة معين',
        'image': 'assets/images/maeen.jpg',
        'page': const DetailsMaeen(),
      },
      {
        'name': 'قصر سيئون',
        'image': 'assets/images/sayoon.jpg',
        'page': const DetailsSayoon(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("الممالك اليمنية القديمة"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: kingdoms.length,
        itemBuilder: (context, index) {
          final item = kingdoms[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            elevation: 3,
            child: ListTile(
              contentPadding: const EdgeInsets.all(8),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  item['image']!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 60,
                      height: 60,
                      color: Colors.grey[200],
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    );
                  },
                ),
              ),
              title: Text(
                item['name']!,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item['page']),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
