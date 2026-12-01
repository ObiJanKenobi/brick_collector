import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'app_colors.dart';

/// Read once per app run — the version can't change while the app is running.
final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();

/// App version + build number (from `pubspec.yaml`'s `version:`), pinned to the
/// bottom of the drawer like in the movie collector. Renders nothing until (or
/// if) the platform lookup resolves.
class VersionLabel extends StatelessWidget {
  const VersionLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: _packageInfo,
      builder: (context, snapshot) {
        final info = snapshot.data;
        if (info == null) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Version ${info.version} (${info.buildNumber})',
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ),
        );
      },
    );
  }
}
