import 'package:flutter/material.dart';
import 'package:ssw3401lab/screen/home.dart';
import 'package:ssw3401lab/screen/settings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;
  int _selectedIndex = 0;

  void _toggleTheme() {
    setState(() {
      if(_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

  //keeping track of the index
  void _onNavigationTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  //private widget for BottomNavigationBar
  BottomNavigationBar _bottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onNavigationTapped,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.star), label: "Settings"),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: _selectedIndex == 0
      ? HomePage(
        someBar: _bottomNavigationBar(),
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,  
      )
      :SettingScreen(
        BottomNavigationBar: _bottomNavigationBar(),
      ),
    );
  }
}

