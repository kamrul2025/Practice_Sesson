import 'package:flutter/material.dart';

class Class_3 extends StatelessWidget {
  const Class_3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Hello World!'),
      ),
      body: Stack(
        children: [
          Container(width: 200, height: 200, color: Colors.blueGrey),
          Positioned(
            left: 21,
            top: 21,
            bottom: 21,
            right: 21,
            child: Container(width: 200, height: 200, color: Colors.blue),
          ),
          Positioned(
            top: 40,
            left: 40,
            right: 40,
            bottom: 40,
            child: Container(width: 200, height: 200, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
