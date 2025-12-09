import 'package:flutter/material.dart';

class MyCustomLoader extends StatelessWidget {
  final bool inAsyncCall;
  final Widget child;
  final double opacity;

  const MyCustomLoader({
    super.key,
    required this.inAsyncCall,
    required this.child,
    this.opacity = 0.5,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (inAsyncCall)
          Opacity(
            opacity: opacity,
            child: ModalBarrier(dismissible: false, color: Colors.black),
          ),
        if (inAsyncCall)
          const Center(
            child: CircularProgressIndicator(),
          ),
      ],
    );
  }
}
