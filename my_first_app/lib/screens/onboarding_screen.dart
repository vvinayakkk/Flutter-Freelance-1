import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFfbab66), Color(0xFFf7418c)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Text('Welcome to Boutique', style: GoogleFonts.poppins(fontSize: 34, color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text('Discover curated fashion & lifestyle products', style: GoogleFonts.poppins(color: Colors.white70, fontSize: 16)),
            const SizedBox(height: 24),
            Image.network('https://images.unsplash.com/photo-1520975698519-3f0c55a8f3f1?q=80&w=800&auto=format&fit=crop&ixlib=rb-4.0.3&s=abcdef123456', height: 220),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14)),
              onPressed: () => Navigator.of(context).pushReplacementNamed('/home'),
              child: Text('Get Started', style: GoogleFonts.poppins(fontSize: 16)),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
