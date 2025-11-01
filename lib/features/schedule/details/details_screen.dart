import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('دار الحجر')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/dar_alhajar.jpg', fit: BoxFit.cover),
            const SizedBox(height: 20),
            const Text(
              'دار الحجر',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'يقع دار الحجر في وادي ظهر شمال غرب صنعاء، وهو من أهم المعالم التاريخية في اليمن. '
                    'بُني في القرن الثامن عشر الميلادي على صخرة ضخمة، وكان مقراً صيفياً للإمام يحيى حميد الدين. '
                    'يتميز بتصميمه المعماري الفريد الذي يجمع بين الطراز اليمني التقليدي والجمال الطبيعي.',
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
