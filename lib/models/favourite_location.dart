class FavouriteLocation {
  final double lat;
  final double lng;
  final String area;
  final String pincode;
  final String digipin;

  FavouriteLocation({
    required this.lat,
    required this.lng,
    required this.area,
    required this.pincode,
    required this.digipin,
  });

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
      'area': area,
      'pincode': pincode,
      'digipin': digipin,
    };
  }

  factory FavouriteLocation.fromJson(Map<String, dynamic> json) {
    return FavouriteLocation(
      lat: json['lat'],
      lng: json['lng'],
      area: json['area'],
      pincode: json['pincode'],
      digipin: json['digipin'],
    );
  }
}
