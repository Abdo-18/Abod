import 'package:flutter/material.dart';
import '../models/launch.dart';

class LaunchDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Launch launch = ModalRoute.of(context)!.settings.arguments as Launch;
    return Scaffold(
      appBar: AppBar(title: Text(launch.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (launch.image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  launch.image!,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(Icons.rocket, size: 100),
                ),
              ),
            const SizedBox(height: 20),
            Text(
              launch.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              launch.details ?? 'Mafe4 information',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
