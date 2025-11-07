import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:task_8club/model/hotspot.dart';
import 'package:task_8club/model/response.dart';

class HotspotsRepository {
  static const _baseUrl = 'https://staging.chamberofsecrets.8club.co/v1';
  static final _dio = Dio(BaseOptions(baseUrl: _baseUrl));

  static Future<List<Hotspot>> fetchHotspots() async {
    try {
      final response = await _dio.get('/experiences?active=true');
      final data = ApiResponse.fromMap(response.data as Map<String, dynamic>);
      return data.hotspots;
    } catch (e) {
      log('Error fetching hotspots: $e');
      return [];
    }
  }
}
