import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// arahkan ke halaman login dulu
import 'tampilan/login_tampilan.dart';

void main() {
  runApp(const ProviderScope(child: AplikasiMakanan()));
}

class AplikasiMakanan extends StatelessWidget {
  const AplikasiMakanan({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YOPIFOOD',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        fontFamily: 'Poppins',

        primaryColor: const Color(0xFFB22222),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFB22222),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
        ),

        scaffoldBackgroundColor: Colors.white,

        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFB22222),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          type: BottomNavigationBarType.fixed,
        ),

        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 2,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
      ),

      // BUKA LOGIN PERTAMA
      home: const LoginTampilan(),
    );
  }
}
