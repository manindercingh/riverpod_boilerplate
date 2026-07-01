import 'package:flutter/material.dart';
import 'package:boilerplate_riverpod/app/constants/assets.dart';
import 'package:boilerplate_riverpod/core/utils/app_utils.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';
import 'package:boilerplate_riverpod/shared/widgets/common_image_widget.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final double height, fontSize;
  final bool showBackButton;
  final Color backgroundColor;
  final Gradient? backgroundGradient;
  final VoidCallback? onBackPressed;

  const CommonAppBar({
    super.key,
    this.title,
    this.onBackPressed,
    this.showBackButton = true,
    this.height = 65,
    this.fontSize = 20,
    this.backgroundColor = Colors.white,
    this.backgroundGradient,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    Utils.changeStatusBarColor(statusBarColor: backgroundColor);

    return SafeArea(
      child: Column(
        children: [
          Container(
            color: backgroundColor,
            height: height,
            width: context.width,
            child: Stack(
              children: [
                Visibility(
                  visible: showBackButton,
                  replacement: SizedBox.shrink(),
                  child: InkWell(
                    onTap: () {
                      if (onBackPressed != null) {
                        onBackPressed!();
                        return;
                      }
                      back(context);
                    },
                    child: SizedBox(
                      height: height,
                      child: Padding(
                        padding: const EdgeInsets.all(14).copyWith(left: 24),
                        child: CommonImageWidget(
                          img: Assets.icBack,
                          height: 16,
                          width: 25,
                        ),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    title ?? "",
                    style: context.appTextTheme.headlineMedium?.copyWith(
                      fontSize: fontSize,
                    ),
                  ),
                ),
                SizedBox(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
