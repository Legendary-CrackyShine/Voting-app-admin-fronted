import 'package:flutter/material.dart';
import 'package:voting_admin/utils/Consts.dart';

class Trianglepainter extends CustomPainter {
  var mSize;

  Trianglepainter(this.mSize);

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint();
    paint.color = SIDEBAR_COLOR;
    paint.style = PaintingStyle.fill; // Fill the rectangle

    // Define the rectangle
    final rect = Rect.fromLTWH(
      0, // x: left
      0, // y: top
      mSize.width / 6, // width
      mSize.height * 2, // height
    );

    // Draw the rectangle
    canvas.drawRect(rect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
