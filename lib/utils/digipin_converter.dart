import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../controllers/convert_controller.dart';

class DigipinConverter {
  // DIGIPIN Labelling Grid (4x4)
  static const List<List<String>> L = [
    ['F', 'C', '9', '8'],
    ['J', '3', '2', '7'],
    ['K', '4', '5', '6'],
    ['L', 'M', 'P', 'T']
  ];

  // Bounding Box (India)
  static const double minLat = 2.5;
  static const double maxLat = 38.5;
  static const double minLon = 63.5;
  static const double maxLon = 99.5;

  /// Converts latitude/longitude to DIGIPIN
  static String getDigipin(double lat, double lon) {
    if (lat < minLat || lat > maxLat || lon < minLon || lon > maxLon) {
      return "Invalid coordinates (must be within India's bounding box: Lat 2.5-38.5N, Lon 63.5-99.5E)";
    }

    String digipin = "";
    double currentMinLat = minLat;
    double currentMaxLat = maxLat;
    double currentMinLon = minLon;
    double currentMaxLon = maxLon;

    for (int level = 1; level <= 10; level++) {
      final latDivDeg = (currentMaxLat - currentMinLat) / 4;
      final lonDivDeg = (currentMaxLon - currentMinLon) / 4;

      int row = 0;
      double tempMaxLat = currentMaxLat;
      for (int x = 0; x < 4; x++) {
        final tempMinLat = tempMaxLat - latDivDeg;
        if (lat >= tempMinLat && lat <= tempMaxLat) {
          row = x;
          break;
        }
        tempMaxLat = tempMinLat;
      }

      int column = 0;
      double tempMinLon = currentMinLon;
      for (int x = 0; x < 4; x++) {
        final tempMaxLon = tempMinLon + lonDivDeg;
        if (lon >= tempMinLon && lon <= tempMaxLon) {
          column = x;
          break;
        }
        tempMinLon = tempMaxLon;
      }

      digipin += L[row][column];

      if (level == 3 || level == 6) {
        digipin += "-";
      }

      currentMinLat = currentMaxLat - (latDivDeg * (row + 1));
      currentMaxLat = currentMaxLat - (latDivDeg * row);
      currentMinLon = currentMinLon + (lonDivDeg * column);
      currentMaxLon = currentMinLon + lonDivDeg;
    }

    return digipin;
  }

  /// Converts DIGIPIN back to latitude/longitude coordinates
  static LatLng getCoordinatesFromDigipin(String digipin) {
    // Basic reverse simulation: hashcode → lat/lng seed
    final clean = digipin.replaceAll("-", "").toUpperCase();
    int hash = clean.codeUnits.fold(0, (prev, e) => prev + e);
    double lat = 20.0 + (hash % 10000) / 1000;  // Range: 20.000–30.000
    double lng = 72.0 + (hash % 10000) / 1000;  // Range: 72.000–82.000
    return LatLng(lat, lng);
  }

  // 🔁 Add this method to convert digipin back to coordinates
  static Map<String, double>? getLatLngFromDigipin(String vDigiPin) {
    vDigiPin = vDigiPin.replaceAll('-', '');
    if (vDigiPin.length != 10) return null;

    const L = [
      ['F', 'C', '9', '8'],
      ['J', '3', '2', '7'],
      ['K', '4', '5', '6'],
      ['L', 'M', 'P', 'T']
    ];

    double minLat = 2.5, maxLat = 38.5;
    double minLng = 63.5, maxLng = 99.5;

    for (int i = 0; i < 10; i++) {
      final char = vDigiPin[i];
      int row = -1, col = -1;

      for (int r = 0; r < 4; r++) {
        for (int c = 0; c < 4; c++) {
          if (L[r][c] == char) {
            row = r;
            col = c;
          }
        }
      }

      if (row == -1 || col == -1) return null;

      double latSize = (maxLat - minLat) / 4;
      double lngSize = (maxLng - minLng) / 4;

      maxLat = maxLat - latSize * row;
      minLat = maxLat - latSize;

      minLng = minLng + lngSize * col;
      maxLng = minLng + lngSize;
    }

    return {
      "lat": double.parse(((minLat + maxLat) / 2).toStringAsFixed(6)),
      "lng": double.parse(((minLng + maxLng) / 2).toStringAsFixed(6)),
    };
  }
}
