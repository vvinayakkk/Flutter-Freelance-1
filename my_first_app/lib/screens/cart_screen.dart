import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/cart_service.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Your Cart', style: GoogleFonts.poppins(color: Colors.black)), backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: ValueListenableBuilder(
        valueListenable: cartService.items,
        builder: (context, List<CartItem> items, _) {
          if (items.isEmpty) {
            return Center(child: Text('Your cart is empty', style: GoogleFonts.poppins(fontSize: 16)));
          }
          return Column(children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final c = items[index];
                  return Row(children: [
                    SizedBox(width: 80, height: 80, child: Image.network(c.product.imageUrl, fit: BoxFit.cover)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(c.product.title, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)), Text('\$${c.product.price.toStringAsFixed(2)}', style: GoogleFonts.poppins(color: Colors.grey[700]))])),
                    Row(children: [IconButton(onPressed: () => cartService.updateQuantity(c.product, c.quantity - 1), icon: const Icon(Icons.remove)), Text(c.quantity.toString()), IconButton(onPressed: () => cartService.updateQuantity(c.product, c.quantity + 1), icon: const Icon(Icons.add))])
                  ]);
                },
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemCount: items.length,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Total', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)), Text('\$${cartService.total.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold))]),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: () => Navigator.of(context).pushNamed('/checkout'), style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)), child: Text('Checkout', style: GoogleFonts.poppins())),
              ]),
            )
          ]);
        },
      ),
    );
  }
}
