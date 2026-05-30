import 'package:flutter/material.dart';

class BigPlayButton extends StatelessWidget {
  final VoidCallback onTap;
  const BigPlayButton({Key? key, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(colors: [Color(0xFFFFC107), Color(0xFFFF5722)]),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6))],
        ),
        child: Center(
          child: Icon(Icons.play_arrow, size: 80, color: Colors.white),
        ),
      ),
    );
  }
}

