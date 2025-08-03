import 'package:flutter/foundation.dart';

class Rocket {
  final String id;
  final String name;
  final String image;
  final int height;
  final int mass;
  final String firstFlight;

  Rocket({
    required this.id,
    required this.name,
    required this.image,
    required this.height,
    required this.mass,
    required this.firstFlight,
  });

  factory Rocket.fromJson(Map<String, dynamic> json) {
    final List? images = json['flickr_images'];
    return Rocket(
      id: json['id'] ?? '',
      name: json['name'] ?? 'Unknown',
      image: (images != null && images.isNotEmpty) ? images.first : '',
      height: json['height']?['meters']?.toInt() ?? 0,
      mass: json['mass']?['kg']?.toInt() ?? 0,
      firstFlight: json['first_flight'] ?? 'Unknown',
    );
  }
}

