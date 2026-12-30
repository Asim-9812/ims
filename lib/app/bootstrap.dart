import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/network/dio_client.dart';
import '../core/network/network_info.dart';
import '../core/storage/local_storage.dart';
import '../core/storage/secure_storage.dart';
import 'app.dart';

// Top-level Providers for Core Dependencies
final localStorageProvider = Provider<LocalStorage>((ref) {
  return HiveLocalStorageImpl();
});

final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageServiceImpl(storage: const FlutterSecureStorage());
});

final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfoImpl(connectivity: Connectivity());
});

final dioClientProvider = Provider<DioClient>((ref) {
  final networkInfo = ref.watch(networkInfoProvider);
  final secureStorage = ref.watch(secureStorageProvider);
  return DioClient(networkInfo, secureStorage: secureStorage);
});

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Local Storage (Hive)
  final localStorage = HiveLocalStorageImpl();
  await localStorage.init();

  // Run app inside ProviderScope
  runApp(
    DevicePreview(
      enabled: kDebugMode, // DevicePreview active only in web debug mode or controlled flag
      builder: (context) => const ProviderScope(child: ImsApp()),
    ),
  );
}
