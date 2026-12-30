import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextBox extends StatefulWidget {
  final IconData? icon;
  final double? fontSize, iconSize;
  final String? preText, postText;
  final Color? boxColor, fontColor;
  final FontWeight fw;
  final TextDecoration textDecoration;
  const CustomTextBox({
    super.key,
    this.icon,
    this.fontSize,
    this.iconSize,
    this.preText = '',
    this.postText = '',
    this.boxColor = Colors.transparent,
    this.fontColor,
    this.fw = FontWeight.normal,
    this.textDecoration = TextDecoration.none,
  });

  @override
  State<CustomTextBox> createState() => _CustomTextBoxState();
}

class _CustomTextBoxState extends State<CustomTextBox> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.h, vertical: 3.r),
      decoration: BoxDecoration(
        color: widget.boxColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          if (widget.icon != null) ...[
            Icon(
              widget.icon,
              color: widget.fontColor,
              size: widget.iconSize ?? 14.r,
            ),
          ],
          Text(
            "${widget.preText} ${widget.postText}",
            style: TextStyle(
              color: widget.fontColor ?? Theme.of(context).colorScheme.primary,
              fontWeight: widget.fw,
              fontSize: widget.fontSize,
              decoration: widget.textDecoration,
            ),
          ),
        ],
      ),
    );
  }
}
