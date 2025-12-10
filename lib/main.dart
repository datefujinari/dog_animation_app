import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void main() {
  runApp(const MaterialApp(home: AnimationDemo()));
}

class AnimationDemo extends StatelessWidget {
  const AnimationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lottie 組み合わせデモ')),
      body: PageView( // 3. スワイプで画面切り替え
        children: [
          // ページ1: 縦並び & 右寄せ
          Container(
            width: double.infinity, // 横幅いっぱいに広げる（右寄せのため）
            color: Colors.blue[50],
            child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center, // 2. 右寄せ
                  children: [
                    const Text('縦並び & 中央寄せ'),
                    Lottie.asset('assets/Pochita Improved.json', width: 500), // 1. 縦に並べる
                    Lottie.asset('assets/Taking the Duggy out.json', width: 500),
                  ],
                ),
            ),
          ),

          // ページ2: 重ねて表示
          Container(
            color: Colors.green[50],
            child: Center(
              child: Stack( // 4. 重ねる
                alignment: Alignment.center,
                children: [
                  // 1. 奥（背景）：木を植える人
                  Lottie.asset('assets/Carpenter planting a tree.json', width: 500),

                  // 2. 手前：葉っぱ（ここに透明度を入れる）
                  Opacity(  // <--- Opacityウィジェットで囲みます
                    opacity: 0.5, // ここで数値を指定（0.0〜1.0）
                    child: Lottie.asset('assets/leaves.json', width: 500),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}