import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(Points_counter());
}

class Points_counter extends StatefulWidget {
  @override
  State<Points_counter> createState() => _Points_counterState();
}

class _Points_counterState extends State<Points_counter> {
  int teamApoints = 0;

  int teamBpoints = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
      appBar: AppBar(
        title: Text('points counter'),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            FontAwesomeIcons.trophy, // This is the competition cup icon
            size: 60,
            color: Colors.orange,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(children: [
                Text(
                  'Team A',
                  style: TextStyle(
                    fontSize: 24,
                  ),
                ),
                Container(
                  width: 70,
                  height: 90,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$teamApoints',
                      style: TextStyle(
                        fontSize: 39,
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamApoints++;
                    });
                  },
                  child: Text(
                    'Add 1 point',
                    style: TextStyle(color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      maximumSize: Size(155, 50)),
                ),
                SizedBox(
                  height: 16,
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamApoints += 2;
                    });
                  },
                  child: Text(
                    'Add 2 point',
                    style: TextStyle(color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      maximumSize: Size(155, 50)),
                ),
                SizedBox(
                  height: 16,
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamApoints += 3;
                    });
                  },
                  child: Text(
                    'Add 3 point',
                    style: TextStyle(color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      maximumSize: Size(155, 50)),
                ),
              ]),
              SizedBox(
                height: 450,
                child: VerticalDivider(
                  color: const Color.fromARGB(255, 152, 146, 146),
                  indent: 60,
                ),
              ),
              Column(children: [
                Text(
                  'Team B',
                  style: TextStyle(
                    fontSize: 24,
                  ),
                ),
                Container(
                  width: 70,
                  height: 90,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$teamBpoints',
                      style: TextStyle(
                        fontSize: 39,
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamBpoints++;
                    });
                  },
                  child: Text(
                    'Add 1 point',
                    style: TextStyle(color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      maximumSize: Size(155, 50)),
                ),
                SizedBox(
                  height: 16,
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamBpoints += 2;
                    });
                  },
                  child: Text(
                    'Add 2 point',
                    style: TextStyle(color: const Color.fromARGB(224, 0, 0, 0)),
                  ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      maximumSize: Size(155, 50)),
                ),
                SizedBox(
                  height: 16,
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamBpoints += 3;
                    });
                  },
                  child: Text(
                    'Add 3 point',
                    style: TextStyle(color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      maximumSize: Size(155, 50)),
                ),
              ]),
            ],
          ),
          SizedBox(
            height: 50,
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                teamApoints = 0;
                teamBpoints = 0;
              });
            },
            child: Text(
              'Reset',
              style: TextStyle(fontSize: 18, color: Colors.black),
            ),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, maximumSize: Size(355, 50)),
          ),
        ],
      ),
    ));
  }
}
