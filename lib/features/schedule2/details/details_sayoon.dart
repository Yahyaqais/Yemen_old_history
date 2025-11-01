import 'package:flutter/material.dart';

class DetailsSayoon extends StatelessWidget {
  const DetailsSayoon({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("قصر سيئون")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/sayoon.jpg'),
            const SizedBox(height: 16),
            const Text(
              "قصر سيئون",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "يُعد قصر سيئون أحد أبرز المعالم التاريخية في اليمن، "
                  "ويقع في حضرموت. بُني من الطين بأسلوب معماري مدهش "
                  "ويُعتبر من أكبر القصور الطينية في العالم.",
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
