import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'Screens/mainlayout.dart'; 

void main() {
  runApp(const MainApp());
}

class MyScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
      };
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      scrollBehavior: MyScrollBehavior(),
      home: const MainLayoutScreen(), // <--- التغيير هنا
    );
  }
}