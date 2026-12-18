import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget{
  final Widget BottomNavigationBar;

  const SettingScreen({
    super.key,
    required this.BottomNavigationBar,
  });


  Widget build(BuildContext context){
    return Scaffold(
      body: const Text(""),
    
      bottomNavigationBar: BottomNavigationBar,
    );
  }
}