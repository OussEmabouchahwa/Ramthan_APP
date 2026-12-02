import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_icons.dart';

/// The Sakina logo (gold star with a crescent). Same drawing as the app icon.
///   const AppLogo(size: 72)
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(AppIcons.logo, width: size, height: size);
  }
}
