import 'package:flutter/material.dart';

class CropAdviceScreen extends StatelessWidget {
  const CropAdviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "🌾 فصل کی معلومات جلد آرہی ہے",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        textDirection: TextDirection.rtl,
      ),
    );
  }
}
