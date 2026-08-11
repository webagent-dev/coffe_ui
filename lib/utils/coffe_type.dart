import 'package:flutter/material.dart';

class CoffeType extends StatelessWidget {
  final String coffeText;
  final bool isSelect;
  

  const CoffeType({required this.coffeText, super.key, required this.isSelect});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Text(
          coffeText,
          style: TextStyle(
            fontSize: 18.0,
            color: isSelect ? Colors.orange : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
