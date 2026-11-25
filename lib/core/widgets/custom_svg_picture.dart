import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSvgPicture extends StatelessWidget {
  const CustomSvgPicture({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.withColorFilter = true,
  });

  final String path;
  final bool withColorFilter;
  final double? height;
  final double? width;

  /// TODO:named constructor
  const CustomSvgPicture.withoutColor({
    super.key,
    required this.path,
    this.width,
    this.height,
  }) : withColorFilter = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: SvgPicture.asset(
        path,
        height: this.height,
        width: this.width,
        colorFilter: withColorFilter
            ? ColorFilter.mode(
                Theme.of(context).colorScheme.secondary,
                BlendMode.srcIn,
              )
            : null,
      ),
    );
  }
}
