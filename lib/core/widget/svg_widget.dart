import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgWidget extends StatelessWidget {
  final String imagePath;
  final Color? color;
  final double? height;
  final double? width;
  final double radius;
  final BoxFit fit;
  const SvgWidget({super.key, required this.imagePath, this.color, this.height, this.width, this.radius=0, this.fit=BoxFit.cover});
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(radius)),
      child:SvgPicture.asset(imagePath,fit: fit,width: width,height: height,color:color!,) ,
    );
  }
}
