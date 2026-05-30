import 'package:flutter/material.dart';

class AudioButton extends StatelessWidget {
  final VoidCallback onTap;
  const AudioButton({Key? key, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
        child: const Icon(Icons.volume_up, color: Colors.white),
      ),
    );
  }
}

