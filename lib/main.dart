import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/past_launches_screen.dart';
import 'screens/upcoming_launches_screen.dart';
import 'screens/launch_details_screen.dart';
import 'screens/rocket_list_screen.dart';
import 'screens/rocket_details_screen.dart';

void main() {
  runApp(SpaceXApp());
}

class SpaceXApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AbdoX',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      routes: {
        '/past-launches': (_) => PastLaunchesScreen(),
        '/upcoming-launches': (_) => UpcomingLaunchesScreen(),
        '/launch-details': (_) => LaunchDetailsScreen(),
        '/rocket-list': (_) => RocketListScreen(),
        '/rocket-details': (_) => RocketDetailsScreen(),
      },
    );
  }
}
