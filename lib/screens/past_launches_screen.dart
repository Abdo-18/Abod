import 'package:flutter/material.dart';
import '../models/launch.dart';
import '../services/spacex_api_service.dart';
import '../widgets/launch_tile.dart';

class PastLaunchesScreen extends StatefulWidget {
  @override
  _PastLaunchesScreenState createState() => _PastLaunchesScreenState();
}

class _PastLaunchesScreenState extends State<PastLaunchesScreen> {
  late Future<List<Launch>> _future;

  @override
  void initState() {
    super.initState();
    _future = SpaceXApiService.getPastLaunches();
  }

  Future<void> _refreshData() async {
    setState(() {
      _future = SpaceXApiService.getPastLaunches();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Past Launches')),
      body: FutureBuilder<List<Launch>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snapshot.hasError)
            return Center(child: Text('7sl error'));
          final launches = snapshot.data!;
          return RefreshIndicator(
            onRefresh: _refreshData,
            child: ListView(
              children: launches.map((launch) => LaunchTile(
                launch: launch,
                onTap: () {
                  Navigator.pushNamed(context, '/launch-details', arguments: launch);
                },
              )).toList(),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              icon: Icon(Icons.rocket),
              label: Text('Rockets'),
              onPressed: () {
                Navigator.pushNamed(context, '/rocket-list');
              },
            ),
            ElevatedButton.icon(
              icon: Icon(Icons.upcoming),
              label: Text('Upcoming'),
              onPressed: () {
                Navigator.pushNamed(context, '/upcoming-launches');
              },
            ),
          ],
        ),
      ),
    );
  }
}
