import 'package:flutter/material.dart';

class DetailsSaba extends StatelessWidget {
  const DetailsSaba({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("مملكة سبأ")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/saba.jpg'),
            const SizedBox(height: 16),
            const Text(
              "مملكة سبأ",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "تُعد مملكة سبأ من أعظم الممالك اليمنية القديمة، "
                  "واشتهرت بثروتها وقوة تجارتها وازدهار حضارتها، "
                  "وكانت عاصمتها مدينة مأرب المشهورة بسد مأرب العظيم.",
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
