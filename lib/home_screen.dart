import 'dart:async';

import 'package:flutter/material.dart';
import 'package:corona_detector/world_states.dart';
import 'package:get/get.dart';

import 'dart:math' as math;

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late final AnimationController controller =
      AnimationController(duration: Duration(seconds: 3), vsync: this)
        ..repeat();

  void dispose() {
    super.dispose();

    controller.dispose();
  }

  void initState() {
    super.initState();

    Timer(const Duration(seconds: 5), () {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => WorldState()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedBuilder(
              animation: controller,
              child: Container(
                height: 200,
                width: 200,
                child: Center(
                    child: Image(
                        image: AssetImage(
                  'assets/images/virus.png',
                ))),
              ),
              builder: (BuildContext context, Widget? child) {
                return Transform.rotate(
                  angle: controller.value * 2.0 * math.pi,
                  child: child,
                );
              }),
          SizedBox(
            height: 10,
          ),
          Align(
            alignment: Alignment.center,
            child: Center(
                child: Text(
              'Covid-19\nTracker App',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 25),
            )),
          )
        ],
      ),
    );
  }
}
