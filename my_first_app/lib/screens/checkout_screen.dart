import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/cart_service.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = cartService.total;
    return Scaffold(
      appBar: AppBar(title: Text('Checkout', style: GoogleFonts.poppins(color: Colors.black)), backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Delivery address', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('John Doe'), const SizedBox(height: 4), Text('123 Flutter Lane, AppCity'), const SizedBox(height: 12), TextButton(onPressed: () {}, child: Text('Change Address'))]))),
          const SizedBox(height: 16),
          Text('Payment', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Card(child: ListTile(title: Text('Pay on Delivery'), leading: Radio(value: 0, groupValue: 0, onChanged: (_) {}))),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Total', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)), Text('\$${total.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () {cartService.items.value = []; Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);}, style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)), child: Text('Place Order', style: GoogleFonts.poppins())),
        ]),
      ),
    );
  }
}
