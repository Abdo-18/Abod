import 'package:flutter/foundation.dart';

class Launch {
  final String id;
  final String name;
  final String date;
  final String? image;
  final String? details;

  Launch({
    required this.id,
    required this.name,
    required this.date,
    this.image,
    this.details,
  });

  factory Launch.fromJson(Map<String, dynamic> json) {
    final flickrImages = json['links']['flickr']['original'] as List?;
    final patchImage = json['links']['patch']?['small'];
    return Launch(
      id: json['id'],
      name: json['name'],
      date: json['date_utc'],
      image: (flickrImages != null && flickrImages.isNotEmpty)
          ? flickrImages[0]
          : (patchImage != null && patchImage.toString().isNotEmpty ? patchImage : null),
      details: json['details'],
    );
  }
}
