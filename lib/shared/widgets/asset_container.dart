import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';

class AssetContainer extends StatelessWidget {
  final Widget child;
  final double padding;
  final Color? color;
  final double? radius;
  final VoidCallback? onTap;

  const AssetContainer({
    super.key,
    required this.child,
    this.padding = 0,
    this.color,
    this.radius,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final containerRadius = radius ?? 8.r;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(containerRadius),
        child: Ink(
          decoration: BoxDecoration(
            color: color ?? AppColors.primaryLight,
            borderRadius: BorderRadius.circular(containerRadius),
          ),
          child: Padding(padding: EdgeInsets.all(padding), child: child),
        ),
      ),
    );
  }
}
