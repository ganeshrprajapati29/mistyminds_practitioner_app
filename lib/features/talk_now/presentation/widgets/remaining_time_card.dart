import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/misty_svg_icon.dart';
import '../../../../data/models/availability.dart';

/// "1h 42m remaining today · Today's window 6:00 PM – 8:00 PM" (ready
/// screen) or "1h 42m remaining in your slot" with a progress bar (online
/// screen).
class RemainingTimeCard extends StatelessWidget {
  const RemainingTimeCard({
    super.key,
    required this.window,
    this.showProgress = false,
  });

  final TalkWindow window;
  final bool showProgress;

  @override
  Widget build(BuildContext context) {
    final Widget timer = AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      child: Text(
        _elapsed(window),
        key: ValueKey<int>(window.used.inSeconds),
        style: AppTypography.timer,
      ),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppSizes.lg,
        AppSizes.lg + 2,
        AppSizes.lg,
        AppSizes.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.lavender,
        borderRadius: AppSizes.brCard,
        border: Border.all(color: AppColors.lavenderStrong),
      ),
      child: showProgress
          ? Column(
              children: <Widget>[
                timer,
                Text(
                  'online time in the last 24 hours · 2-hour goal',
                  style: AppTypography.body(14, color: AppColors.textSecondary),
                ),
                const SizedBox(height: AppSizes.lg),
                ClipRRect(
                  borderRadius: AppSizes.brPill,
                  child: LinearProgressIndicator(
                    value: (window.used.inSeconds / 7200).clamp(0.0, 1.0),
                    minHeight: 5,
                    backgroundColor: AppColors.lavenderStrong,
                  ),
                ),
              ],
            )
          : Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const MistySvgIcon(
                      AppAssets.iconClock,
                      tile: false,
                      size: 34,
                    ),
                    const SizedBox(width: AppSizes.lg),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('2 hours', style: AppTypography.timer),
                        Text(
                          'online time goal',
                          style: AppTypography.body(
                            14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: AppSizes.md),
                Divider(color: AppColors.primary.withValues(alpha: 0.10)),
                const SizedBox(height: AppSizes.md),
                Text(
                  'Used ${_elapsed(window)} in the last 24 hours. '
                  'Pause, resume or stop whenever you need.',
                  textAlign: TextAlign.center,
                  style: AppTypography.body(
                    13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
    );
  }
}

String _elapsed(TalkWindow window) {
  final seconds = window.used.inSeconds.clamp(0, 999999999);
  String two(int value) => value.toString().padLeft(2, '0');
  return '${two(seconds ~/ 3600)}:${two((seconds ~/ 60) % 60)}:${two(seconds % 60)}';
}
