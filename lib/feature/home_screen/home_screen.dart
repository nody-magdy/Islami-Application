
import 'package:flutter/material.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/feature/tabs/hadith_tab/hadith_tab.dart';
import 'package:islami_application/feature/tabs/quran_tab/quran_tab.dart';
import 'package:islami_application/feature/tabs/radio_tab/radio_tab.dart';
import 'package:islami_application/feature/tabs/sebha_tab/sebha_tab.dart';
import 'package:islami_application/feature/tabs/time_tab/time_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> tabs=[
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  int selectedIndex= 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar()
    );
  }
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (newIndex) {
          selectedIndex = newIndex;
          setState(() {});
        },

        items: [
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(IconsManager.quran)), label: "Quran"),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(IconsManager.hadith)),
              label: "Hadith"),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(IconsManager.sebha)), label: "Sebha"),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(IconsManager.radio)), label: "Radio"),
          BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(IconsManager.time)), label: "Time"),

        ]);
  }
  }

