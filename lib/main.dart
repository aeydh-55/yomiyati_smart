import 'package:flutter/material.dart';
import 'package:yomiyati_smart/profile_page.dart';
import 'package:yomiyati_smart/stats_page.dart';
import 'package:yomiyati_smart/tasks_page.dart';
import 'creations_page.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'حياتي اليومية',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Tajawal',
      ),
      home: const MainNavigationPage(),
    );
  }
}

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const ProfilePage(),
    const TasksPage(),
    const StatsPage(),
    const CreationsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'يومي',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'أنا',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: 'مهامي',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'تقدمي',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb_outline),
            label: 'إبداعاتي',
          ),
        ],
      ),
    );
  }
}