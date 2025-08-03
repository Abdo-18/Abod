import 'package:flutter/material.dart';
import '../models/rocket.dart';

class RocketTile extends StatelessWidget {
  final Rocket rocket;
  final VoidCallback onTap;

  const RocketTile({required this.rocket, required this.onTap, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          rocket.image.isNotEmpty
              ? Image.network(
                  rocket.image,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(Icons.rocket),
                )
              : Icon(Icons.rocket),
          SizedBox(height: 8),
          Text(
            rocket.name,
            style: TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
