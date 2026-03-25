import 'package:flutter/material.dart';

/// Shared with [GoRouter] so map / heavy routes can be pushed from the root
/// navigator even when a modal bottom sheet owns the caller [BuildContext].
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
