import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';
import '../data/user_data.dart';

/// Avatar + name + email + last sync.
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.user, this.lastSync});

  final AppUser user;

  /// Last save in the cloud (null = never).
  final DateTime? lastSync;

  String get _syncText {
    if (user.isGuest) return ProfileStrings.guestNote;
    final time = lastSync;
    if (time == null) return ProfileStrings.neverSynced;
    return ProfileStrings.lastSync(
      '${formatShortDate(time)} ${formatClock(time)}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return AppCard(
      radius: AppRadius.xl,
      padding: const EdgeInsets.all(AppSpace.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpace.md,
        children: [
          Row(
            spacing: AppSpace.md,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: c.brand,
                child: Text(
                  user.initial,
                  style: AppTextStyles.h1.copyWith(color: c.textOnBrand),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpace.xxs,
                  children: [
                    Text(user.fullName, style: AppTextStyles.h2),
                    Text(
                      user.email,
                      style: AppTextStyles.caption.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            spacing: AppSpace.xs,
            children: [
              AppIcon(
                AppIcons.cloudCheck,
                size: AppIconSize.sm,
                color: c.textBrand,
              ),
              Text(
                _syncText,
                style: AppTextStyles.caption.copyWith(color: c.textBrand),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
