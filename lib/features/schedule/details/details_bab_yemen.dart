import 'package:flutter/material.dart';

class DetailsBabYemen extends StatelessWidget {
  const DetailsBabYemen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('باب اليمن')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/bab_yemen.jpg', fit: BoxFit.cover),
            const SizedBox(height: 20),
            const Text(
              'باب اليمن',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'يعد باب اليمن من أشهر معالم صنعاء القديمة، وهو المدخل الرئيسي للمدينة التاريخية. '
                    'تم بناؤه قبل أكثر من ألف عام ويعد رمزاً لتاريخ اليمن العريق. '
                    'يحيط به السوق القديم الذي يُعتبر من أقدم الأسواق العربية.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16, height: 1.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
