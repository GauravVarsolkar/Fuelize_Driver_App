import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:atd/features/login_feature/display/provider/login_provider.dart';

class LocationManager {
  static final LocationManager _instance = LocationManager._internal();
  factory LocationManager() => _instance;

  Timer? _locationTimer;

  LocationManager._internal();
  bool _isUpdating = false;

  void startLocationUpdates(String apiToken) {
    if (_locationTimer != null) {
      debugPrint(
          'Location updates already running. Stop first before restarting.');
      return;
    }

    _locationTimer = Timer.periodic(
      const Duration(seconds: 30),
      (Timer timer) async {
        if (_isUpdating) return; // Prevent overlapping updates
        _isUpdating = true;
        Position? position = await _getCurrentLocation();
        if (position != null) {
          await _sendLocationData(apiToken, position);
        }
        _isUpdating = false;
      },
    );
    debugPrint('Location updates started.');
  }

  void stopLocationUpdates() {
    _locationTimer?.cancel();
    _locationTimer = null;
    _isUpdating = false;
    debugPrint('Location timer canceled.');
  }

  Future<Position?> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        debugPrint("Location services are disabled.");
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          debugPrint("Location permission denied.");
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint("Location permission denied forever.");
        return null;
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );
    } catch (e) {
      debugPrint("Error getting current location: $e");
      return null;
    }
  }

  Future<void> _sendLocationData(String apiToken, Position position) async {
     //const url = 'https://delivery.mountmerugroup.com/api/app/vehicle-location';
     const url = 'https://fuelize-uat.mountmerugroup.com/api/app/vehicle-location';

    // const url = 'http://3.109.155.172/api/app/vehicle-location';
    final formattedDate =
        DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    final payload = {
      "locations": [
        {
          "organization_id": 1, // Always 1 as per requirements
          "captured_at": formattedDate,
          "latitude": position.latitude,
          "longitude": position.longitude,
          "accuracy": position.accuracy,
          "altitude": position.altitude,
          "speed": position.speed,
          "speed_accuracy": position.speedAccuracy
        }
      ]
    };

    final headers = {
      'Authorization': 'Bearer $apiToken',
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    };

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: json.encode(payload),
      );

      if (response.statusCode == 200) {
        debugPrint("Location data sent successfully.");
      } else {
        debugPrint(
            "Failed to send location data: ${response.statusCode}, ${response.body}");
      }
    } catch (e) {
      debugPrint("Error sending location data: $e");
    }
  }
}
