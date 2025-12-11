import 'package:flutter/material.dart';
import 'package:noted_app/Landing_Page.dart';
import 'package:noted_app/Notes_Screen.dart';
import 'package:noted_app/Tasks_Screen.dart';

class TabScreen extends StatefulWidget{
  const TabScreen({super.key});
  @override
  State<TabScreen> createState() {
    return _TabScreenState();
  }
}

class _TabScreenState extends State<TabScreen>{
  var currentIndex = 0;
  
  void currentIndexUpdate(int index){
    setState(() {
      currentIndex = index;
    });

  }
  
  @override
  Widget build(BuildContext context) {
    Widget currentScreen = LandingPage();
    if(currentIndex == 1){
     currentScreen = NotesPage();
    }
     if(currentIndex == 2){
      currentScreen = TasksPage();
    }
   return Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: Theme.of(context).bottomNavigationBarTheme.selectedItemColor,
      unselectedItemColor: Theme.of(context).bottomNavigationBarTheme.unselectedItemColor,
      items: [
      BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.notes),label: 'Notes'),
      BottomNavigationBarItem(icon: Icon(Icons.task_alt_sharp),label: 'Tasks')
    ],
    onTap:currentIndexUpdate
    ),
    body:currentScreen,
   );
  }
}