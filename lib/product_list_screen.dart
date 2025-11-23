import 'package:flutter/material.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  final String category;

  ProductListScreen({super.key, required this.category});

  final Map<String, List<Map<String, dynamic>>> products = {
  "Aksesoris Motor": [
    {
      "name": "Handgrip Daytona",
      "price": "50.000",
      "image": "assets/handgripdaytona.jpg"
    },
    {
      "name": "Master Rem Racing",
      "price": "300.000",
      "image": "assets/masterrem.jpg"
    },
  ],

  "Sparepart Racing": [
    {
      "name": "Knalpot Racing",
      "price": "1.200.000",
      "image": "assets/knalpot.jpg"
    },
    {
      "name": "ECU Juken 5",
      "price": "1.450.000",
      "image": "assets/juken5.jpg"
    },
  ],

  "Body & Lampu": [
    {
      "name": "Headlamp BiLED",
      "price": "350.000",
      "image": "assets/lampubiled.jpg"
    },
    {
      "name": "Stoplamp Custom V2",
      "price": "200.000",
      "image": "assets/stoplamp.jpg"
    },
  ],
};


  @override
  Widget build(BuildContext context) {
    final productList = products[category] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        backgroundColor: Colors.redAccent,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: productList.map((product) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(product: product),
                ),
              );
            },
            child: Card(
              elevation: 5,
              shadowColor: Colors.redAccent,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    
                    Image.asset(
                    product["image"],
                    height: 130,   
                    fit: BoxFit.contain,
                    ),

                    const SizedBox(height: 8),
                    Text(
                      product["name"],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Rp ${product['price']}",
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
