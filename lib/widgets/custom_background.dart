import 'package:flutter/material.dart';

class CustomBackground extends StatelessWidget {
  final Widget child;
  const CustomBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.yellow,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/3.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: child,
    );
  }
}
