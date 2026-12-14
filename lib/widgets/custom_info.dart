import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_image.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
    this.showMore = true,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;
  final bool showMore;

  @override
  Widget build(BuildContext context) {
    final Widget leading;
    if (icon != null) {
      leading = SizedBox(
        width: 48.w,
        height: 48.h,
        child: Center(child: icon),
      );
    } else if (imageUrl.trim().isNotEmpty) {
      leading = AppImage(
        path: imageUrl,
        width: 48.w,
        height: 48.h,
        circular: true,
        fallbackIcon: Icons.person,
      );
    } else {
      leading = CircleAvatar(
        radius: 24.r,
        child: const Icon(Icons.person),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          leading,
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: post,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
                CustomText(
                  text: description,
                  fontSize: 13.sp,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
          if (showMore)
            Padding(
              padding: EdgeInsets.only(left: 8.w),
              child: const Icon(Icons.more_horiz, color: Colors.grey),
            ),
        ],
      ),
    );
  }
}
