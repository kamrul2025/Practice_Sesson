import 'package:flutter/material.dart';

class Easymail extends StatefulWidget {
  const Easymail({super.key});

  @override
  State<Easymail> createState() => _EasymailState();
}

class _EasymailState extends State<Easymail> {
  Color composeColor = Colors.blue;
  Color scheduleColor = Colors.blue;
  final List<String> items = ['Inbox', 'Starred', 'Drafted', 'Urgent', 'Spam'];
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        elevation: 7,
        shadowColor: Colors.orangeAccent.withOpacity(0.4),

        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Icon(Icons.check_box, size: 40, color: Colors.tealAccent),
        ),
        titleSpacing: 0,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'easymail',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 5),
            Expanded(
              child: Container(
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search---',
                    hintStyle: TextStyle(color: Colors.grey),
                    suffixIcon: Icon(Icons.search, color: Colors.grey),
                    filled: true,
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              //height: 140,
              width: screenWidth * 1,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(4),
              ),

              child: Row(
                children: [
                  Stack(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          'assets/watson.jpg',
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 14,
                        child: Container(
                          height: 16,
                          width: 16,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  Flexible(
                    child: Text(
                      'Good morning,Watson!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        composeColor = composeColor == Colors.blue
                            ? Colors.green
                            : Colors.blue;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size.fromHeight(60),
                      backgroundColor: composeColor,
                      foregroundColor: Colors.white,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add, color: Colors.white, size: 25),
                        SizedBox(width: 10),

                        Text('Compose', style: TextStyle(fontSize: 15)),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        scheduleColor = scheduleColor == Colors.blue
                            ? Colors.green
                            : Colors.blue;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size.fromHeight(60),
                      backgroundColor: scheduleColor,
                      foregroundColor: Colors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15.0),
                      child: Row(
                        children: [
                          Icon(Icons.video_call, color: Colors.white, size: 25),
                          SizedBox(width: 30),
                          Text('Call', style: TextStyle(fontSize: 15)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(10.0),

                child: Row(
                  children: items.map((text) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: GestureDetector(
                        onTap: () {
                          print('$text clicked!');
                        },
                        child: SizedBox(
                          height: 30,
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  text,
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 18,
                                    // decoration: TextDecoration.underline,  // বাদ দাও
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(height: 2, color: Colors.blue),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(), // map এর পরে toLi
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
