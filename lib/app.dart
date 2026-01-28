import 'package:flutter/material.dart';

import 'google_map_geolocator_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'google Map',
      debugShowCheckedModeBanner: false,
      home: GoogleMapGeolocatorScreen(),
    );
  }
}
