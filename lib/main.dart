import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const MyShopMini());
}

class MyShopMini extends StatelessWidget {
  const MyShopMini({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyShop Mini',
     theme: ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.redAccent,
  colorScheme: const ColorScheme.light(
    primary: Colors.redAccent,
    secondary: Colors.red,
  ),
  scaffoldBackgroundColor: Color(0xFFF2F2F2), 
  cardColor: Colors.white, 
),

      home: HomeScreen(),
    );
  }
}
