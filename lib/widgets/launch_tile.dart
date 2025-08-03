import 'package:flutter/material.dart';
import '../models/launch.dart';

class LaunchTile extends StatelessWidget {
  final Launch launch;
  final VoidCallback onTap;
  
  const LaunchTile({required this.launch, required this.onTap, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 3,
      child: ListTile(
        contentPadding: EdgeInsets.all(10),
        leading: SizedBox(
          width: 80,
          height: 80,
          child: (launch.image != null && launch.image!.isNotEmpty)
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    launch.image!,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Center(child: CircularProgressIndicator(strokeWidth: 2));
                    },
                    errorBuilder: (_, __, ___) => Icon(Icons.rocket, size: 40),
                  ),
                )
              : Icon(Icons.rocket, size: 40),
        ),
        title: Text(
          launch.name,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(launch.date),
        onTap: onTap,
      ),
    );
  }
}
