import 'package:flutter/material.dart';

class DetailsHadramout extends StatelessWidget {
  const DetailsHadramout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('شبام حضرموت')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/hadramout.jpg', fit: BoxFit.cover),
            const SizedBox(height: 20),
            const Text(
              'شبام حضرموت',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'شبام حضرموت تُعرف بمدينة "ناطحات السحاب الطينية"، وهي من أقدم المدن العربية ذات الطابع العمراني المميز. '
                    'بُنيت منازلها الطينية على ارتفاعات شاهقة تصل إلى سبعة طوابق، مما يجعلها تحفة معمارية فريدة. '
                    'تم إدراجها ضمن قائمة التراث العالمي لليونسكو عام 1982.',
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
