import 'package:flutter/material.dart';

/// Root keys for [GoRouter], [MaterialApp.router] snack bars, and FCM deep links.
final GlobalKey<NavigatorState> appRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'appNav');

final GlobalKey<ScaffoldMessengerState> appScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>(debugLabel: 'appMessenger');
