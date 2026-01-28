# Real-Time Location Tracker

📍 Real-Time Location Tracker
A Flutter application that tracks the user's current location in real-time using Google Maps and Geolocator. The app automatically animates the camera to the user's position, maintains a history of movement via polylines, and provides detailed location info through interactive markers.

🚀 Features
Automatic Map Animation: The Google Map view smoothly transitions and centers on the user's live location.

Real-Time Updates: Fetches and updates the user's GPS coordinates every 10 seconds.

Polyline Tracking: Draws a continuous blue line connecting previous and current coordinates to visualize the travel path.

Interactive Marker: A custom marker that reflects the current position. Tapping the marker reveals an Info Window with the exact Latitude and Longitude.

Permissions Handling: Built-in support for requesting necessary Android location permissions.

🛠️ Tech Stack
Framework: Flutter

Map Engine: google_maps_flutter

Location Service: geolocator

Backend: Android Metadata for Google Maps API
