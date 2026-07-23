import 'package:flutter/material.dart';

// استيراد الشاشات
import 'Home/homescreen.dart';
import 'Booking/bookingsscreen.dart';
import 'Search/searchscreen.dart'; 

// استيراد الشريط السفلي
import 'Home/home_widgets/bottomnavbar.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = 0;

  // قائمة الشاشات الأربعة بالترتيب
  final List<Widget> _screens = const [
    Homescreen(),                        // Index 0: الرئيسية
    BookingsScreen(),                    // Index 1: حجوزاتي
    SearchScreen(),                      // Index 2: البحث / التعلم
    Center(child: Text('شاشة حسابي')),   // Index 3: حسابي (مؤقت)
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}