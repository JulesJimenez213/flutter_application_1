import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    required this.onPressed,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      vertical: ScreenUtil().setHeight(10),
      horizontal: ScreenUtil().setWidth(30),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(10)),
    );

    if (buttonType.toLowerCase() == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          foregroundColor: fontColor,
          side: BorderSide(color: outlineColor),
        ),
        child: Text(
          buttonName,
          style: TextStyle(fontSize: ScreenUtil().setSp(12)),
        ),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: padding,
        shape: shape,
        foregroundColor: fontColor,
        backgroundColor: outlineColor,
      ),
      child: Text(
        buttonName,
        style: TextStyle(fontSize: ScreenUtil().setSp(12)),
      ),
    );
  }
}
