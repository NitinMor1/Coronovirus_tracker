// import 'dart:html';

import 'package:flutter/material.dart';
import 'package:corona_detector/app_url.dart';
import 'package:corona_detector/world_states.dart';

class ScreenPage extends StatefulWidget {
  String name;
  String image;
  int totalCases,
      totalDeaths,
      totalRecovered,
      active,
      critical,
      todayRecovered,
      test;
  ScreenPage(
      {Key? key,
      required this.name,
      required this.image,
      required this.active,
      required this.critical,
      required this.test,
      required this.todayRecovered,
      required this.totalCases,
      required this.totalDeaths,
      required this.totalRecovered})
      : super(key: key);
  @override
  State<ScreenPage> createState() => ScreenPageState();
}

class ScreenPageState extends State<ScreenPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text(widget.name),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Card(
                    color: Colors.black,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 100,
                        ),
                        ReusableRow(
                            title: 'Cases',
                            value: widget.totalCases.toString()),
                        ReusableRow(
                            title: 'Recovered',
                            value: widget.totalRecovered.toString()),
                        ReusableRow(
                            title: 'Death',
                            value: widget.totalDeaths.toString()),
                        ReusableRow(
                            title: 'Critical',
                            value: widget.critical.toString()),
                        ReusableRow(
                            title: 'Today Recovered',
                            value: widget.todayRecovered.toString())
                      ],
                    )),
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(widget.image),
                ),
              ],
            )
          ],
        ));
  }
}
