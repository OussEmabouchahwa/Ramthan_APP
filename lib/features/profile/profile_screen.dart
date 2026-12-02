import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../app/theme_controller.dart';
import '../../core/constants/app_config.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/utils/messages.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/stat_tile.dart';
import '../../core/widgets/top_bars.dart';
import 'widgets/app_toggle.dart';
import 'widgets/profile_card.dart';
import 'widgets/settings_group.dart';

/// 09 · حسابي
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _logout() async {
    await authRepository.signOut();
    await progressRepository.clear();
    if (!mounted) return;
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
  }

  /// Tap on "المدينة": ask the GPS for the current city.
  Future<void> _updateLocation() async {
    try {
      await locationRepository.updateFromGps();
      if (!mounted) return;
      setState(() {}); // show the new city
      showMessage(context, ProfileStrings.locationUpdated);
    } catch (error) {
      if (mounted) showMessage(context, error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = authRepository.currentUser;

    return ValueListenableBuilder(
      valueListenable: progressRepository.progress,
      builder: (context, progress, _) {
        final today = DateTime.now();
        return AppPage(
          spacing: AppSpace.lg,
          header: const LargeTopBar(
            title: ProfileStrings.title,
            subtitle: ProfileStrings.subtitle,
          ),
          children: [
            ProfileCard(user: user, lastSync: progress.lastSync),
            StatRow(
              spacing: AppSpace.sm,
              tiles: [
                StatTile(
                  value: '${progress.finishedStories.length}',
                  label: ProfileStrings.storiesDone,
                  big: true,
                ),
                StatTile(
                  value: '${progress.athkarThisWeek(today)}',
                  label: ProfileStrings.athkarThisWeek,
                  big: true,
                ),
                StatTile(
                  value: '${progress.streakDays(today)}',
                  label: ProfileStrings.streakDays,
                  big: true,
                ),
              ],
            ),
            SettingsGroup(
              rows: [
                SettingsRow(
                  icon: AppIcons.moon,
                  label: ProfileStrings.darkMode,
                  trailing: AppToggle(
                    value: themeController.isDark,
                    onChanged: (dark) {
                      themeController.toggleDark(dark); // also saves it
                      setState(() {});
                    },
                  ),
                ),
                SettingsRow(
                  icon: AppIcons.bell,
                  label: ProfileStrings.adhanAlerts,
                  trailing: AppToggle(
                    value: adhanNotifications.settings.value.enabled,
                    onChanged: (on) async {
                      final done = adhanNotifications.setEnabled(on);
                      setState(() {}); // the switch moves at once
                      await done;
                    },
                  ),
                ),
                const SettingsRow(
                  icon: AppIcons.textSize,
                  label: ProfileStrings.fontSize,
                  value: 'متوسط',
                ),
                const SettingsRow(
                  icon: AppIcons.sliders,
                  label: ProfileStrings.calcMethod,
                  value: AppConfig.prayerMethodName,
                ),
                SettingsRow(
                  icon: AppIcons.pin,
                  label: ProfileStrings.city,
                  value: locationRepository.current.value.city,
                  onTap: _updateLocation,
                ),
              ],
            ),
            SettingsGroup(
              rows: [
                SettingsRow(
                  icon: AppIcons.logout,
                  label: ProfileStrings.logout,
                  danger: true,
                  onTap: _logout,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
