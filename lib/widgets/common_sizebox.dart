import 'package:flutter/cupertino.dart';

class CommonSizeBox extends StatelessWidget {
  final double h;
  final double w;

  const CommonSizeBox({this.h = 0, this.w = 0, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: h, width: w);
  }
}