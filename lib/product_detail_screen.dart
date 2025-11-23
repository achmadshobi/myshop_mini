import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        backgroundColor: Colors.redAccent,
      ),
     body: Center(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
  product["image"],
  width: double.infinity,
  height: 300,  
  fit: BoxFit.contain,
),


      const SizedBox(height: 20),
      Text(
        product["name"],
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Text(
        "Rp ${product['price']}",
        style: TextStyle(fontSize: 24, color: Colors.redAccent),
      ),
    ],
  ),
),

    );
  }
}
