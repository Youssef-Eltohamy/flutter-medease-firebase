import 'package:flutter/material.dart';

class CustomLogo extends StatelessWidget {
  final double heightLogo;
  final double widthLogo;
  final String logoPath;
  const CustomLogo({
    super.key,
    this.heightLogo = 100,
    this.widthLogo = 100,
    this.logoPath = "assets/images/logo.png",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: heightLogo,
      width: widthLogo,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.all(
          Radius.circular(50),
        ),
      ),
      child: Image.asset(logoPath),
    );
  }
}
