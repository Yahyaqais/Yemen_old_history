import 'package:flutter/material.dart';
import 'package:yemen_old_history/features/schedule/details/details_bab_yemen.dart';
import 'package:yemen_old_history/features/schedule/details/details_hadramout.dart';
import 'package:yemen_old_history/features/schedule/details/details_screen.dart';
import '../details/details_screen.dart';
import '../details/details_bab_yemen.dart';
import '../details/details_hadramout.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة المعالم مع الصور والصفحات
    final List<Map<String, dynamic>> landmarks = [
      {
        'name': 'دار الحجر',
        'image': 'assets/images/dar_alhajar.jpg',
        'page': const DetailsScreen(),
      },
      {
        'name': 'باب اليمن',
        'image': 'assets/images/bab_yemen.jpg',
        'page': const DetailsBabYemen(),
      },
      {
        'name': 'شبام حضرموت',
        'image': 'assets/images/hadramout.jpg',
        'page': const DetailsHadramout(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("المعالم التاريخية"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: landmarks.length,
        itemBuilder: (context, index) {
          final item = landmarks[index];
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
