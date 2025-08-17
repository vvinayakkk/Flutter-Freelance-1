import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/onboarding_screen.dart';
import 'screens/main_shell.dart';
import 'screens/product_details_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.light();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Boutique',
      theme: base.copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
        colorScheme: base.colorScheme.copyWith(primary: const Color(0xFFf7418c)),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0, foregroundColor: Colors.black),
      ),
      initialRoute: '/',
      routes: {
        '/': (c) => const OnboardingScreen(),
  '/home': (c) => const MainShell(),
        '/product': (c) => const ProductDetailsScreen(),
        '/cart': (c) => const CartScreen(),
        '/checkout': (c) => const CheckoutScreen(),
        '/profile': (c) => const ProfileScreen(),
      },
    );
  }
}
