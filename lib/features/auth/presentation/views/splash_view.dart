import 'dart:async';

import 'package:flutter/material.dart';
import 'package:boilerplate_riverpod/app/constants/assets.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';
import 'package:boilerplate_riverpod/shared/widgets/common_image_widget.dart';

import '../../../../app/routes/routes.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _scaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1.05,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();

    _checkLogin();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            height: context.height,
            width: context.width,
            child: CommonImageWidget(
              img: Assets.imgSplashBg,
              fit: BoxFit.cover,
            ),
          ),
          FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: CommonImageWidget(
                img: Assets.icAppLogo,
                height: 100,
                width: 100,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _checkLogin() {
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        offAllNamed(context, Routes.login);
      }
    });
  }
}
