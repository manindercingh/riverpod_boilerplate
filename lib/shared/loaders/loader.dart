import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:boilerplate_riverpod/app/constants/assets.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';

import '../widgets/common_image_widget.dart';

class LoaderManager {
  static final LoaderManager _instance = LoaderManager._internal();

  factory LoaderManager() => _instance;

  LoaderManager._internal();

  bool _isShowing = false;

  /// Global key to access context without passing it
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  void showLoading() {
    if (_isShowing) return;

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      Future.delayed(Duration.zero).then((value) {
        final context = navigatorKey.currentContext;
        if (context == null) return;
        if (_isShowing) {
          logConsole("already opened", tag: "showLoading");
          return;
        }
        _isShowing = true;
        if (context.mounted) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return Center(child: _LoaderWidget());
            },
          ).whenComplete(() {
            _isShowing = false;
          });
        }
      });
    });
  }

  void closeLoading() {
    if (_isShowing) {
      final context = navigatorKey.currentContext;
      if (context == null) return;
      Navigator.pop(context);
      _isShowing = false;
    }
  }

  bool get isShowing => _isShowing;
}

Widget get loaderWidget => _SharedLoaderWidget();

class _SharedLoaderWidget extends StatelessWidget {
  const _SharedLoaderWidget();

  @override
  Widget build(BuildContext ctx) {
    final context = LoaderManager.navigatorKey.currentContext;
    return Container(
      height: (context?.height ?? 0) * .45,
      width: context?.width,
      alignment: AlignmentGeometry.center,
      padding: EdgeInsets.all(2),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: const Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 80,
              height: 80,
              child: CircularProgressIndicator(color: AppColors.white),
            ),
            CommonImageWidget(img: Assets.icAppLogo, width: 55, height: 55),
          ],
        ),
      ),
    );
  }
}

class _LoaderWidget extends StatelessWidget {
  const _LoaderWidget();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Dialog(
          backgroundColor: AppColors.transparent,
          elevation: 0,
          surfaceTintColor: AppColors.transparent,
          child: Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(color: AppColors.white),
                ),
                CommonImageWidget(img: Assets.icAppLogo, width: 55, height: 55),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
