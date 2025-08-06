import 'package:flutter/material.dart';

class Class2 extends StatelessWidget {
  const Class2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.grey, title: Text('Hello')),
      body: Container(
        margin: EdgeInsets.all(90),
        color: Colors.blueGrey,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Text(
            'Hello World!',
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
        ),
      ),
      /*Padding(
        padding: const EdgeInsets.only(top: 11, left: 35),
        child: Text('Hello World!', style: TextStyle(fontSize: 25)),
      ),*/
    );
  }
}
