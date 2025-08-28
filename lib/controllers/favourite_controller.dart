import 'package:get/get.dart';
import '../models/favourite_location.dart';

class FavouriteController extends GetxController {
  var favourites = <FavouriteLocation>[].obs;

  void addToFavourites(FavouriteLocation location) {
    favourites.add(location);
  }

  void clearFavourites() {
    favourites.clear();
  }
}
