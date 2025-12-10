import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart'; // Lottieをインポート

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white, // 背景色
        appBar: AppBar(title: const Text('Lottie Animation Test')),
        body: Center(
          // ここでLottieを表示！
          child: Lottie.asset(
            'assets/roading.json', // ファイル名は実際に置いたものに合わせてね
            width: 300,        // サイズ指定（任意）
            height: 300
            ,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}