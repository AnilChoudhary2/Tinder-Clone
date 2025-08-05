import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tinder_demo/presentation/config/app_color.dart';
import 'package:tinder_demo/presentation/config/app_route_path.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () async {
      context.pushReplacement(AppRoutePath.dashboard);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: const Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.0),
            child: Text(
              "Tinder App",
              style: TextStyle(
                fontWeight:
                FontWeight.w700,
                fontSize: 25,
                color:
                AppColor.whiteFFFFFF,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
