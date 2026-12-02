import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../core/widgets/ornament.dart';

/// Green header of the login page: logo, app name, tagline and two stars.
class LoginHero extends StatelessWidget {
  const LoginHero({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final topInset = MediaQuery.paddingOf(context).top;

    return Container(
      // Figma: 276 high including the 47px status bar.
      height: 229 + topInset,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: c.brand,
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(AppRadius.xxl),
        ),
      ),
      child: Stack(
        children: [
          // Ornaments: positions copied from Figma (they go out of the box,
          // the extra part is cut by `clipBehavior`).
          const Positioned(
            right: -140,
            top: -70,
            child: Ornament(size: 320, opacity: 0.22),
          ),
          const Positioned(
            left: -60,
            bottom: -54,
            child: Ornament(size: 180, opacity: 0.18),
          ),
          // Texts in the middle.
          Padding(
            padding: EdgeInsets.only(top: topInset),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpace.sm,
                children: [
                  const AppLogo(size: 56),
                  Text(
                    AppStrings.appName,
                    style: AppTextStyles.wordmark.copyWith(
                      color: c.textOnBrand,
                    ),
                  ),
                  Text(
                    AppStrings.tagline,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(color: c.textOnBrand),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
