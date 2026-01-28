import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapGeolocatorScreen extends StatefulWidget {
  const GoogleMapGeolocatorScreen({super.key});

  @override
  State<GoogleMapGeolocatorScreen> createState() =>
      _GoogleMapGeolocatorScreenState();
}

class _GoogleMapGeolocatorScreenState extends State<GoogleMapGeolocatorScreen> {
  GoogleMapController? _mapController;
  Position? _currentPosition;
  Timer? _locationTimer;
  List<LatLng> _polylineCoordinates = [];
  Set<Polyline> _polylines = {};
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getMyLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Google Map & Geolocator'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(24.75875502625319, 90.39852663874626),
          zoom: 16,
        ),
        onMapCreated: (GoogleMapController controller) {
          _mapController = controller;
          if (_currentPosition != null) {
            _myLocationAnimation();
          }
        },
        trafficEnabled: true,
        myLocationButtonEnabled: true,
        myLocationEnabled: true,
        compassEnabled: true,
        polylines: _polylines,
        markers: _currentPosition == null
            ? {}
            : {
                Marker(
                  markerId: MarkerId('My Location'),
                  position: LatLng(
                    _currentPosition!.latitude,
                    _currentPosition!.longitude,
                  ),
                  infoWindow: InfoWindow(
                    title: "My current location",
                    snippet: _currentPosition.toString(),
                  ),
                ),
              },
      ),
    );
  }

  Future<void> _getMyLocation() async {
    _checkLocationPermissionAndService(
      onSuccess: () async {
        Position position = await Geolocator.getCurrentPosition();
        _currentPosition = position;
        if (_currentPosition != null) {
          _myLocationAnimation();
          _currentRunningPosition();
        }
        setState(() {});
      },
    );
  }

  void _currentRunningPosition() {
    _locationTimer = Timer.periodic(Duration(seconds: 10), (timer) async {
      await _checkLocationPermissionAndService(
        onSuccess: () async {
          Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
          );
          _currentPosition = position;
          final newPoint = LatLng(
            _currentPosition!.latitude,
            _currentPosition!.longitude,
          );

          _polylineCoordinates.add(newPoint);

          _polylines = {
            Polyline(
              polylineId: PolylineId('running_route'),
              points: _polylineCoordinates,
              color: Colors.blue,
              width: 5,
              startCap: Cap.roundCap,
              endCap: Cap.roundCap,
            ),
          };
          _myLocationAnimation();
          setState(() {});
        },
      );
    });
  }

  Future<void> _checkLocationPermissionAndService({
    required VoidCallback onSuccess,
  }) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (_isLocationPermissionGranted(permission)) {
      bool isLocationServiceEnabled =
          await Geolocator.isLocationServiceEnabled();
      if (isLocationServiceEnabled) {
        onSuccess();
      } else {
        Geolocator.openLocationSettings();
      }
    } else {
      LocationPermission requestPermission =
          await Geolocator.requestPermission();
      if (_isLocationPermissionGranted(requestPermission)) {
        _getMyLocation();
        return;
      }
    }
  }

  bool _isLocationPermissionGranted(LocationPermission permission) {
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  void _myLocationAnimation() {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(
            _currentPosition!.latitude,
            _currentPosition!.longitude,
          ),
          zoom: 18,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _locationTimer?.cancel();
    super.dispose();
  }
}
