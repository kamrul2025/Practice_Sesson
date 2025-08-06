import 'package:flutter/material.dart';

class Center_app extends StatelessWidget {
  const Center_app({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 200,
          height: 200,
          color: Colors.blueGrey,
          child: Center(
            child: Text(
              'This Is Container',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
