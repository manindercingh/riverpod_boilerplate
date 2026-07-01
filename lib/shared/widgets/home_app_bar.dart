import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';

class HomeAppBar extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackTap;
  final Widget? leading;
  final List<Widget>? actions;

  const HomeAppBar({
    super.key,
    required this.title,
    this.showBackButton = false,
    this.onBackTap,
    this.leading,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 56.h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: 56.w,
                  child:
                      leading ??
                      (showBackButton
                          ? IconButton(
                              onPressed: () {
                                if (onBackTap != null) {
                                  onBackTap!();
                                } else {
                                  Navigator.of(context).maybePop();
                                }
                              },
                              icon: Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: AppColors.black,
                                size: 18.sp,
                              ),
                            )
                          : null),
                ),
              ),
              Container(
                constraints: BoxConstraints(maxWidth: context.width * .7),
                alignment: AlignmentGeometry.center,
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.appTextTheme.headlineMedium?.copyWith(
                    fontSize: 17.spMin,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: SizedBox(
                  width: 56.w,
                  child: actions == null
                      ? null
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: actions!,
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
