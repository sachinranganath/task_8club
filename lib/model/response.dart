import 'package:task_8club/model/hotspot.dart';

class ApiResponse {
  final List<Hotspot> hotspots;

  const ApiResponse({required this.hotspots});

  factory ApiResponse.fromMap(Map<String, dynamic> map) {
    return ApiResponse(
      hotspots: List<Hotspot>.from(
        (map['data']['experiences'] as List).map<Hotspot>(
          (x) => Hotspot.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }
}
