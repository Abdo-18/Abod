import 'package:flutter/material.dart';
import '../models/rocket.dart';
import '../services/spacex_api_service.dart';
import '../widgets/rocket_tile.dart';

class RocketListScreen extends StatefulWidget {
  @override
  _RocketListScreenState createState() => _RocketListScreenState();
}

class _RocketListScreenState extends State<RocketListScreen> {
  late Future<List<Rocket>> _future;

  @override
  void initState() {
    super.initState();
    _future = SpaceXApiService.getRockets();
  }

  Future<void> _refreshData() async {
    setState(() {
      _future = SpaceXApiService.getRockets();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rockets')),
      body: FutureBuilder<List<Rocket>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snapshot.hasError)
            return Center(child: Text('7sl error'));
          final rockets = snapshot.data!;
          return RefreshIndicator(
            onRefresh: _refreshData,
            child: GridView.count(
              crossAxisCount: 2,
              padding: EdgeInsets.all(10),
              children: rockets.map((rocket) => RocketTile(
                rocket: rocket,
                onTap: () {
                  Navigator.pushNamed(context, '/rocket-details', arguments: rocket);
                },
              )).toList(),
            ),
          );
        },
      ),
    );
  }
}
