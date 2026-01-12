import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حول المشروع')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'To Do List App',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'هذا المشروع هو تطبيق قائمة المهام (To Do List) باستخدام Flutter.\n\n'
              'الفريق:\n- الطالب: محمد احمد عبد القادر محمد\n الرقم الجامعي :202220063\n- الطالب 2\n- الطالب 3\n\n'
              'الميزات:\n- إضافة المهام وحفظها محليًا\n- حذف المهام\n- تصنيفات لكل مهمة\n- واجهة مستخدم بسيطة وMaterial Design\n- Navigation بين الشاشات\n- حفظ واسترجاع البيانات باستخدام SharedPreferences',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
