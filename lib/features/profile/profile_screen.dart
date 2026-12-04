import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../app/theme_controller.dart';
import '../../core/constants/app_config.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/messages.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/list_group.dart';
import '../../core/widgets/stat_panel.dart';
import 'widgets/profile_card.dart';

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
    final c = context.colors;
    final user = authRepository.currentUser;
    return ValueListenableBuilder(
      valueListenable: progressRepository.progress,
      builder: (context, progress, _) {
        final today = DateTime.now();
        return AppPage(
          title: ProfileStrings.title,
          subtitle: ProfileStrings.subtitle,
          children: [
            ProfileCard(user: user, lastSync: progress.lastSync),
            const SizedBox(height: AppSpace.lg),
            StatPanel(
              items: [
                (
                  value: '${progress.finishedStories.length}',
                  label: ProfileStrings.storiesDone,
                ),
                (
                  value: '${progress.athkarThisWeek(today)}',
                  label: ProfileStrings.athkarThisWeek,
                ),
                (
                  value: '${progress.streakDays(today)}',
                  label: ProfileStrings.streakDays,
                ),
              ],
            ),
            const SizedBox(height: AppSpace.lg),
            ListGroup(
              children: [
                // System / light / dark, saved on the phone.
                ValueListenableBuilder(
                  valueListenable: themeController,
                  builder: (context, mode, _) => ListTile(
                    leading: const ListLead(icon: Icon(AppIcons.palette)),
                    title: const Text(ProfileStrings.appearance),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: AppSpace.sm),
                      child: SegmentedButton<ThemeMode>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text(ProfileStrings.themeSystem),
                          ),
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text(ProfileStrings.themeLight),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text(ProfileStrings.themeDark),
                          ),
                        ],
                        selected: {mode},
                        onSelectionChanged: (s) =>
                            themeController.setMode(s.first),
                      ),
                    ),
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: adhanNotifications.settings,
                  builder: (context, alerts, _) => SwitchListTile(
                    secondary: const ListLead(icon: Icon(AppIcons.bell)),
                    title: const Text(ProfileStrings.adhanAlerts),
                    value: alerts.enabled,
                    onChanged: adhanNotifications.setEnabled,
                  ),
                ),
                const ListTile(
                  leading: ListLead(icon: Icon(AppIcons.tune)),
                  title: Text(ProfileStrings.calcMethod),
                  subtitle: Text(AppConfig.prayerMethodName),
                ),
                ListTile(
                  leading: const ListLead(icon: Icon(AppIcons.pin)),
                  title: const Text(ProfileStrings.city),
                  subtitle: Text(locationRepository.current.value.city),
                  trailing: const Icon(AppIcons.myLocation),
                  onTap: _updateLocation,
                ),
              ],
            ),
            const SizedBox(height: AppSpace.lg),
            ListGroup(
              children: [
                ListTile(
                  leading: Icon(AppIcons.logout, color: c.alert),
                  title: Text(
                    ProfileStrings.logout,
                    style: TextStyle(color: c.alert),
                  ),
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
