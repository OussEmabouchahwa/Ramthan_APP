import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/list_group.dart';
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
    return ListGroup(
      padding: const EdgeInsets.all(AppSpace.xl),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpace.lg,
          children: [
            Row(
              spacing: AppSpace.lg,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: c.goldContainer,
                  child: Text(
                    user.initial,
                    style: AppTextStyles.headline.copyWith(color: c.goldText),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpace.xxs,
                    children: [
                      Text(
                        user.fullName,
                        style: AppTextStyles.titleLarge.copyWith(color: c.ink),
                      ),
                      Text(
                        user.email,
                        style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              spacing: AppSpace.sm,
              children: [
                Icon(AppIcons.cloudDone, size: AppIconSize.sm, color: c.goldText),
                Flexible(
                  child: Text(
                    _syncText,
                    style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
