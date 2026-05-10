import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:talkhub_app/main.dart';

void main() {
  testWidgets('shows login and enters hub shell', (WidgetTester tester) async {
    await tester.pumpWidget(const JinghuHubApp());

    expect(find.text('镜湖-hub'), findsOneWidget);
    expect(find.text('天津师大统一认证登录'), findsOneWidget);

    await tester.tap(find.text('天津师大统一认证登录'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
