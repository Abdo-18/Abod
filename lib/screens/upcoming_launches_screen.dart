import 'package:flutter/material.dart';
import '../models/launch.dart';
import '../services/spacex_api_service.dart';
import '../widgets/launch_tile.dart';

class UpcomingLaunchesScreen extends StatefulWidget {
  @override
  _UpcomingLaunchesScreenState createState() => _UpcomingLaunchesScreenState();
}

class _UpcomingLaunchesScreenState extends State<UpcomingLaunchesScreen> {
  late Future<List<Launch>> _future;

  @override
  void initState() {
    super.initState();
    _future = SpaceXApiService.getUpcomingLaunches();
  }

  Future<void> _refreshData() async {
    setState(() {
      _future = SpaceXApiService.getUpcomingLaunches();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Upcoming Launches')),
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
    );
  }
}
