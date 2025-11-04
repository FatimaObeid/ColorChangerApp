import 'dart:math';

import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  Color color1 = Colors.blue;

  int red = 0;
  int green = 0;
  int blue = 0;

  int directionCounter = 0;

  Alignment begin = Alignment.centerLeft;
  Alignment end = Alignment.centerRight;

  String message = "";

  void colorchange() {
    setState(() {
      color1 = Color.fromRGBO(
        Random().nextInt(256),
        Random().nextInt(256),
        Random().nextInt(256),
        1,
      );
      red = color1.red;
      green = color1.green;
      blue = color1.blue;
    });
  }

  void changeDirection() {
    setState(() {
      if (directionCounter == 0) {
        begin = Alignment.centerLeft;
        end = Alignment.centerRight;
        directionCounter++;
        message = "Vertical";
      } else if (directionCounter == 1) {
        begin = Alignment.topCenter;
        end = Alignment.bottomCenter;
        directionCounter++;
        message = "Horizontal";
      } else if (directionCounter == 2) {
        begin = Alignment.topLeft;
        end = Alignment.bottomRight;
        directionCounter++;
        message = "Left Right";
      } else {
        begin = Alignment.topRight;
        end = Alignment.bottomLeft;
        directionCounter++;
        message = "Right Left";
        directionCounter = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: begin,
              end: end,
              colors: [color1, Color.fromARGB(134, 205, 200, 200), color1],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white),
                  ),
                  onPressed: colorchange,
                  label: Text(
                    'Change Color',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Red: ${color1.red}  Green: ${color1.green}  Blue: ${color1.blue}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                ),
                onPressed: changeDirection,
                label: Text(
                  'Change Direction',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(message, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
