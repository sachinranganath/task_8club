import 'package:equatable/equatable.dart';

class Hotspot extends Equatable {
  final int id;
  final String name;
  final String description;
  final String imageUrl;

  const Hotspot({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
  });

  factory Hotspot.fromMap(Map<String, dynamic> map) {
    return Hotspot(
      id: map['id'] as int,
      name: map['name'] as String,
      description: map['description'] as String,
      imageUrl: map['image_url'] as String,
    );
  }

  @override
  List<Object?> get props => [id];
}
