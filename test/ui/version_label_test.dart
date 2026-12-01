import 'package:brick_collector/ui/version_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  testWidgets('shows version and build number', (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'Brick Collector',
      packageName: 'brick_collector',
      version: '1.2.3',
      buildNumber: '4',
      buildSignature: '',
    );
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: VersionLabel())));
    await tester.pumpAndSettle();
    expect(find.text('Version 1.2.3 (4)'), findsOneWidget);
  });
}
