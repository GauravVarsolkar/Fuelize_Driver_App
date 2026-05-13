

import 'package:atd/core/services/location_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_map_math/flutter_geo_math.dart';

import '../../utils/helper.dart';

class GeofencingService {
  static Future<BuildContext?> checkDistance(
      {required double latitude, required double longitude, required BuildContext context}) async {
    return await LocationService().determinePosition().then((position) async {



      double distance = FlutterMapMath().distanceBetween(
          latitude,
          longitude,
          position.latitude,
          position.longitude,
          "meters"
      );

      print("Distance Between my location to client : $distance");
      print(position.latitude);
      print(position.longitude);

      if (position.latitude - 0.00050 <= latitude &&
          latitude <= latitude + 0.00050 &&
          position.longitude - 0.00050 <= longitude &&
          longitude <= position.longitude + 0.0050) {

          showSnackBar(context: context, message: 'Success');
      } else {
        showSnackBar(context: context, message: 'Failed');
      }
    });
  }
}
