import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final splashInitializationProvider = FutureProvider.autoDispose<bool>((
  ref,
) async {
  // Total splash duration: 2s fill + 2s wait = 4 seconds total before moving to home
  await Future.delayed(const Duration(seconds: 4));
  return true;
});
