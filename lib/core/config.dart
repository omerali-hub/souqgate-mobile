import 'dart:convert';
import 'package:dio/dio.dart';

class AppConfig {
  final String baseUrl;
  final String apiVersion;
  AppConfig({required this.baseUrl, required this.apiVersion});

  static AppConfig? _cached;

  static Future<AppConfig> load() async {
    if (_cached != null) return _cached!;
    final dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));
    final res = await dio.get('https://api.souqgate.com/mobile-config.json');
    final data = res.data is Map ? res.data : json.decode(res.data as String);
    _cached = AppConfig(
      baseUrl: (data['base_url'] as String).replaceAll(RegExp(r'/+$'), ''),
      apiVersion: data['api_version']?.toString() ?? 'mock',
    );
    return _cached!;
  }
}
