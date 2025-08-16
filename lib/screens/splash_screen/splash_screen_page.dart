import 'dart:async';
import 'package:construction_admin/routes/routes.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller)
      ..addListener(() {
        setState(() {});
      });

    _controller.forward();

    Timer(
      const Duration(seconds: 3),
          () => Navigator.pushReplacementNamed(context, ConstructionAdminRoutes.loginRoute)
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 18, 19, 83).withOpacity(_animation.value),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Animate(
            effects: const [FadeEffect(), ScaleEffect()],
            child: Padding(
              padding: const EdgeInsets.only(top: 0),
              child: Container(
                width: 100,
                height: 90,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: AssetImage("images/logo.png"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Animate(
            effects: const [FadeEffect(), ScaleEffect()],
            child: Padding(
              padding: const EdgeInsets.only(top: 0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('VINSUP',style:TextStyle(fontSize: 35,fontFamily: 'Poppins',color: Colors.white,fontWeight: FontWeight.bold) ,),

              ),
            ),
          ),
          const SizedBox(
            height: 50,
          ),
          Animate(
            effects: const [FadeEffect(), ScaleEffect()],
            child: Padding(
              padding: const EdgeInsets.only(top: 0),
              child: Container(
                width: 360,
                height: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: AssetImage("images/construction.png"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 20,
          ),
          Animate(
            effects: const [FadeEffect()],
            child: const Text(
              "Construction App",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(
            height: 55,
          ),
          Animate(
            effects: const [ScaleEffect()],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                    height: 30, width: 30, child: Image.asset('images/logo.png')),
                const SizedBox(
                  width: 6,
                ),
                const Text(
                  "Powered by Vinsup ",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}