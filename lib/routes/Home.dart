import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rollcall/Manager/Week.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Timer? _timer;
  DateTime dateTime = DateTime.now();

  Week w = Week();

  @override
  void initState() {
    super.initState();

    w.getWeekBatch();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        dateTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget navButton(
      IconData icon, String text, String route, BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(), // makes it round
        padding: const EdgeInsets.all(20), // controls size
        backgroundColor: Colors.blue, // button color
        foregroundColor: Colors.white, // icon + text color
        elevation: 5, // shadow
      ),
      onPressed: () {},
      child: Column(children: [Icon(icon), Text("Absent")]),
    );
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('EEE d MMM').format(dateTime);

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Hello, User", style: TextStyle(fontSize: 25)),
                Icon(Icons.person_sharp, size: 30),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(0, 6, 20, 6),
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color.fromARGB(255, 255, 181, 181),
              ),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(7), topRight: Radius.circular(7)),
              color: const Color.fromARGB(255, 255, 213, 213),
            ),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black),
                children: [
                  TextSpan(text: DateFormat('EEE ').format(dateTime)),
                  TextSpan(
                    text: DateFormat('d ').format(dateTime),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: DateFormat(' MMM').format(dateTime)),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            decoration: BoxDecoration(
              border: Border.all(
                color: Color.fromARGB(255, 0, 174, 255),
              ),
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(7),
                  bottomRight: Radius.circular(7)),
              color: const Color.fromARGB(255, 0, 174, 255),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.fromLTRB(7, 2, 7, 5),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: Center(
                      child: Text(
                    DateFormat('hh').format(dateTime),
                    style: TextStyle(fontSize: 36),
                  )),
                ),
                SizedBox(
                  width: 22,
                  child: Center(
                      child: Text(
                    ":",
                    style: TextStyle(fontSize: 36),
                  )),
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(7, 2, 7, 5),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: Center(
                      child: Text(
                    DateFormat('mm').format(dateTime),
                    style: TextStyle(fontSize: 36),
                  )),
                ),
                SizedBox(width: 15),
                Container(
                  padding: EdgeInsets.fromLTRB(7, 2, 7, 5),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: Center(
                      child: Text(
                    DateFormat('a').format(dateTime),
                    style: TextStyle(fontSize: 35),
                  )),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(30, 25, 30, 0),
            child: Column(children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  navButton(Icons.person_off_rounded, "Absent", "", context),
                  navButton(Icons.do_not_disturb_on, "Holiday", "", context),
                  navButton(Icons.present_to_all, "Upcoming", "", context),
                ],
              )
            ]),
          ),
          Column(
            children: [
              Container(
                alignment: Alignment.centerRight,
                child: Text("Hello"),
              )
            ],
          )
        ],
      ),
    );
  }
}
