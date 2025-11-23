import 'package:flutter/material.dart';
import 'product_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {"name": "Aksesoris Motor", "icon": Icons.build},
    {"name": "Sparepart Racing", "icon": Icons.speed},
    {"name": "Body & Lampu", "icon": Icons.lightbulb},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MyShop Mini - Racing Edition"),
        backgroundColor: Colors.redAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Modifikasi Motor",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductListScreen(
                            category: cat["name"],
                          ),
                        ),
                      );
                    },
                    child: Card(
  elevation: 4,
  shadowColor: Colors.redAccent,
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(cat["icon"], size: 40, color: Colors.redAccent),
        const SizedBox(height: 10),
        Text(cat["name"], style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  ),
),

                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
