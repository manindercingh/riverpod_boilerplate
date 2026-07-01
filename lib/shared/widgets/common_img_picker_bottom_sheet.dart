import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:boilerplate_riverpod/app/constants/assets.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';
import 'package:boilerplate_riverpod/shared/widgets/common_image_widget.dart';
import 'package:boilerplate_riverpod/shared/widgets/gradient_text.dart';

class ImagePickerSheetContent extends StatelessWidget {
  final VoidCallback onTapCamera;
  final VoidCallback onTapGallery;
  final String cameraLabel;
  final String galleryLabel;

  const ImagePickerSheetContent({
    super.key,
    required this.onTapCamera,
    required this.onTapGallery,
    required this.cameraLabel,
    required this.galleryLabel,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = context.appTextTheme.bodyMedium?.copyWith(
      fontSize: 18.spMin,
      fontWeight: FontWeight.w800,
      color: AppColors.black,
    );
    final Size size = Size(50, 70);
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          50.pixelH,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: onTapCamera,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightBlackColor),

                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      CommonImageWidget(
                        img: Assets.camera,
                        height: size.height,
                        width: size.width,
                        svgColorFilter: AppColors.lightBlackColor,
                      ),
                      GradientText(cameraLabel, style: textStyle),
                    ],
                  ),
                ),
              ),
              (MediaQuery.of(context).size.width * 0.2).pixelW,
              InkWell(
                onTap: onTapGallery,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightBlackColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      CommonImageWidget(
                        img: Assets.gallery,
                        height: size.height,
                        width: size.width,
                        svgColorFilter: AppColors.lightBlackColor,
                      ),
                      GradientText(galleryLabel, style: textStyle),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
