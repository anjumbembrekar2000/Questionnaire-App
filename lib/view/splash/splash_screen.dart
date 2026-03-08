import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../helper/app_routes.dart';

import 'package:get/get.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();
    _navigateToLogin();
  }

  void _navigateToLogin() {

    Future.delayed(const Duration(seconds: 3), () {

      final box = Hive.box('sessionBox');
      bool isLogin = box.get('isLogin') ?? false;

      if (isLogin) {
        Get.offNamed(AppRoutes.home);
      } else {
        Get.offNamed(AppRoutes.login);
      }

    });

  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Image.asset(
            'assets/app_logo.png',
            width: Get.width,
            height: Get.height,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}