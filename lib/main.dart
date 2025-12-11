import 'package:flutter/material.dart';
import 'package:noted_app/Tab_Screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final theme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: Colors.black,
  appBarTheme: AppBarTheme(
  backgroundColor:  Colors.black,
  titleTextStyle: TextStyle(color: Colors.white,fontSize: 22),
  centerTitle: true,
  iconTheme: IconThemeData(color: Colors.purple,size: 24)),
  textTheme: TextTheme(
    bodySmall: TextStyle(color: Colors.white,fontSize: 14),
    titleLarge:  TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),
    bodyMedium: TextStyle(color: Colors.white,fontSize: 16),
    bodyLarge: TextStyle(color: Colors.white )),
  iconTheme: IconThemeData(color: Colors.purple,size: 24),
  cardColor: Colors.amber,
  snackBarTheme: SnackBarThemeData(
    actionTextColor: Colors.purple,
    backgroundColor: Colors.black
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Colors.black,
    selectedItemColor:  Colors.purple,
    unselectedItemColor: Colors.grey
  ),
  cardTheme: CardThemeData(
    color: Colors.purple,
  )
);

void main(){
  runApp(ProviderScope(
    child: MaterialApp(
    theme: theme,
    home: TabScreen(),
  ),
  ));
}

