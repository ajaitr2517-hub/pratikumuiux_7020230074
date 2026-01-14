// ignore_for_file: duplicate_import

import 'package:flutter/material.dart';
import 'package:pratikumuiux_7020230074/screens/splash_screen.dart';
import 'screens/splash_screen.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Menghilangkan banner "Debug" di pojok kanan atas
      debugShowCheckedModeBanner: false, 
      
      title: 'Aplikasi Toko Online',
      
      // Mengatur tema aplikasi
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      
      // BAGIAN PENTING:
      // Di sini kita mengganti 'MyHomePage' (counter app) menjadi 'HomePage' (toko kita)
      home: SplashScreen(),
    );
  }
}