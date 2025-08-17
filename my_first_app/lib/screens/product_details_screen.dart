import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/product.dart';
import '../services/cart_service.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Hero(tag: 'product_${product.id}', child: CachedNetworkImage(imageUrl: product.imageUrl, height: 320, fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(product.title, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(children: [const Icon(Icons.star, color: Colors.amber), const SizedBox(width: 6), Text(product.rating.toString())]),
                const SizedBox(height: 12),
                Text('\$${product.price.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 16),
                Text(product.subtitle, style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700])),
                const SizedBox(height: 24),
                Row(children: [Expanded(child: OutlinedButton(onPressed: () => Navigator.of(context).pop(), child: Text('Continue Shopping', style: GoogleFonts.poppins()))), const SizedBox(width: 12), Expanded(child: ElevatedButton(onPressed: () {cartService.add(product); Navigator.of(context).pushNamed('/cart');}, child: Text('Add to Cart', style: GoogleFonts.poppins())))]),
              ]),
            )
          ],
        ),
      ),
    );
  }
}
