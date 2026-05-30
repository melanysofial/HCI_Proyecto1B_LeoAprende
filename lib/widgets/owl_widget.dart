import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OwlWidget extends StatelessWidget {
  final double size;
  const OwlWidget({Key? key, this.size = 140}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      child: Lottie.network(
        'https://assets10.lottiefiles.com/packages/lf20_jtbfg2nb.json',
        width: size,
        height: size,
        fit: BoxFit.contain,
      ),
    );
  }
}

