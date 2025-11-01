import 'package:flutter/material.dart';

class DetailsMaeen extends StatelessWidget {
  const DetailsMaeen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("مملكة معين")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/maeen.jpg'),
            const SizedBox(height: 16),
            const Text(
              "مملكة معين",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "كانت مملكة معين من أوائل الممالك اليمنية التي ازدهرت في مجال التجارة، "
                  "وكانت عاصمتها قرناو، وتُعتبر من الممالك التي أسهمت في تطوير الكتابة المسندية القديمة.",
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
