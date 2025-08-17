import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile', style: GoogleFonts.poppins(color: Colors.black)), backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(radius: 36, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1545996124-1c286d8b66b1?q=80&w=400&auto=format&fit=crop&ixlib=rb-4.0.3&s=abc123')),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('John Doe', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)), Text('john.doe@example.com', style: GoogleFonts.poppins(color: Colors.grey[700]))])
          ]),
          const SizedBox(height: 24),
          Text('Order History', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Card(child: ListTile(title: Text('Order #1234', style: GoogleFonts.poppins()), subtitle: Text('2 items - Delivered', style: GoogleFonts.poppins()))),
          const SizedBox(height: 12),
          Card(child: ListTile(title: Text('Order #1221', style: GoogleFonts.poppins()), subtitle: Text('1 item - Delivered', style: GoogleFonts.poppins()))),
          const SizedBox(height: 24),
          Text('Settings', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Card(child: ListTile(leading: const Icon(Icons.settings), title: Text('App Settings', style: GoogleFonts.poppins()))),
          Card(child: ListTile(leading: const Icon(Icons.help_outline), title: Text('Help & Support', style: GoogleFonts.poppins()))),
        ]),
      ),
    );
  }
}
