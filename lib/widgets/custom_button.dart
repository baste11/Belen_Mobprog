import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

// Reusable button. buttonType: 'elevated' (default), 'outlined', or 'text'.
class CustomButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback onPressed;
  final String buttonType;
  final Color fontColor;
  final Color outlineColor;

  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = 'elevated',
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(30),
      vertical: ScreenUtil().setHeight(10),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    final label = CustomText(
      text: buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: fontColor,
    );

    switch (buttonType.toLowerCase()) {
      case 'outlined':
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding,
            shape: shape,
            side: BorderSide(color: outlineColor),
          ),
          child: label,
        );
      case 'text':
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(padding: padding, shape: shape),
          child: label,
        );
      default:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(padding: padding, shape: shape),
          child: label,
        );
    }
  }
}