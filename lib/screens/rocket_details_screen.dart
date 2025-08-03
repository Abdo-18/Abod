import 'package:flutter/material.dart';
import '../models/rocket.dart';

class RocketDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Rocket rocket = ModalRoute.of(context)!.settings.arguments as Rocket;

    return Scaffold(
      appBar: AppBar(title: Text(rocket.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            rocket.image != null
                ? Image.network(
                    rocket.image!,
                    errorBuilder: (_, __, ___) => Icon(Icons.rocket),
                  )
                : Icon(Icons.rocket),
            SizedBox(height: 20),
            Table(
              columnWidths: {
                0: IntrinsicColumnWidth(),
              },
              children: [
                TableRow(children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('Height:', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('${rocket.height} m'),
                  ),
                ]),
                TableRow(children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('Mass:', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('${rocket.mass} kg'),
                  ),
                ]),
                TableRow(children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('First Flight:', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text(rocket.firstFlight),
                  ),
                ]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
