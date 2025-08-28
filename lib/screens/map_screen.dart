import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../controllers/favourite_controller.dart';
import '../controllers/map_controller.dart';
import '../models/favourite_location.dart';
import '../widgets/digipin_qr_popup.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {



  final mapCtrl = Get.put(MapController());
  final favCtrl = Get.put(FavouriteController());
  final FlutterTts flutterTts = FlutterTts();

  GoogleMapController? _mapController;
  LatLng? _currentLocation;
  bool _loading = true;
  bool _showPopup = false;
  Offset? _tapPosition;
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final args = Get.arguments;

      if (args != null && args['lat'] != null && args['lng'] != null && args['digipin'] != null) {
        final double lat = args['lat'];
        final double lng = args['lng'];
        final String digipin = args['digipin'];

        _currentLocation = LatLng(lat, lng);
        mapCtrl.lat.value = lat;
        mapCtrl.lng.value = lng;
        mapCtrl.digipin.value = digipin;

        await mapCtrl.reverseGeocode(lat, lng);

        _markers = {
          Marker(
            markerId: const MarkerId('selected_marker'),
            position: _currentLocation!,
            infoWindow: InfoWindow(title: 'DIGIPIN: $digipin'),
          ),
        };

        setState(() {
          _showPopup = true;
          _loading = false;
        });

        await Future.delayed(const Duration(milliseconds: 300));
        _mapController?.animateCamera(CameraUpdate.newLatLngZoom(_currentLocation!, 16));
      } else {
        _getCurrentLocation();
      }
    });
    _getCurrentLocation();
  }


  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) await Geolocator.openLocationSettings();

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) return;
    }

    Position position =
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);
      _loading = false;
    });

    _mapController?.animateCamera(CameraUpdate.newLatLngZoom(_currentLocation!, 15));
  }
  Map<MarkerId, Marker> _markerMap = {};

  void _addMarker(double lat, double lng, String digipin) {
    final markerId = MarkerId('converted_location');
    final marker = Marker(
      markerId: markerId,
      position: LatLng(lat, lng),
      infoWindow: InfoWindow(title: 'Digipin: $digipin'),
    );

    setState(() {
      _markerMap[markerId] = marker;
    });
  }


  Future<void> _handleLongPress(LatLng position) async {
    await mapCtrl.reverseGeocode(position.latitude, position.longitude);
    await _mapController?.animateCamera(CameraUpdate.newLatLng(position));

    ScreenCoordinate? screenCoord = await _mapController?.getScreenCoordinate(position);
    if (screenCoord == null) return;

    final devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    Offset offset = Offset(screenCoord.x / devicePixelRatio, screenCoord.y / devicePixelRatio);

    setState(() {
      _tapPosition = offset;
      _showPopup = true;
      _markers = {
        Marker(markerId: const MarkerId("selected_location"), position: position),
      };
    });
  }

  void speakDigipin(String digipin) async {
    await flutterTts.setLanguage("en-IN");
    await flutterTts.speak("Your Digipin is $digipin");
  }

  Widget _buildPopup() {
    if (_tapPosition == null) return const SizedBox();

    return Positioned(
      left: 15,
      right: 15,
      top: 20,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => Row(
              children: [
                const Icon(Icons.location_on, size: 20, color: Colors.blue),
                const SizedBox(width: 6),
                Text(
                  "Latitude: ${mapCtrl.lat.value.toStringAsFixed(6)}",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            )),
            const SizedBox(height: 8),
            Obx(() => Row(
              children: [
                const Icon(Icons.explore, size: 20, color: Colors.green),
                Text(
                  "Longitude: ${mapCtrl.lng.value.toStringAsFixed(6)}",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            )),
            const SizedBox(height: 8),
            Obx(() => Row(
              children: [
                const Icon(Icons.local_post_office, size: 20, color: Colors.orange),
                Text(
                  "Pincode: ${mapCtrl.pincode.value}",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            )),
            const SizedBox(height: 4),
            Obx(() => Row(
              children: [
                const Icon(Icons.map, size: 20, color: Colors.purple),
                Text(
                  "Area: ${mapCtrl.area.value}",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            )),
            const SizedBox(height: 12),
            Row(
              children: const [
                Icon(Icons.pin_drop, size: 20, color: Colors.red),
                SizedBox(width: 6),
                Text(
                  "Your digipin for selected location:",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Obx(() => Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade100,
              ),
              child: Text(
                mapCtrl.digipin.value,
                style: const TextStyle(
                  fontSize: 22,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  tooltip: 'Copy',
                  icon: const Icon(Icons.copy, color: Colors.blue),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: mapCtrl.digipin.value));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("DIGIPIN copied!")),
                    );
                  },
                ),
                IconButton(
                  tooltip: 'QR Code',
                  icon: const Icon(Icons.qr_code, color: Colors.black),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => DigipinQrPopup(
                        digipin: mapCtrl.digipin.value,
                        lat: mapCtrl.lat.value,
                        lng: mapCtrl.lng.value,
                      ),
                    );
                  },
                ),
                IconButton(
                  tooltip: 'Speak',
                  icon: const Icon(Icons.volume_up, color: Colors.deepPurple),
                  onPressed: () => speakDigipin(mapCtrl.digipin.value),
                ),
                IconButton(
                  tooltip: 'Share',
                  icon: const Icon(Icons.share, color: Colors.teal),
                  onPressed: () {
                    Share.share(
                      "DIGIPIN 📍: ${mapCtrl.digipin.value}\nArea: ${mapCtrl.area.value}, "
                          "Pincode: ${mapCtrl.pincode.value}\nLatitude: ${mapCtrl.lat.value}, "
                          "Longitude: ${mapCtrl.lng.value}",
                    );
                  },
                ),
                IconButton(
                  tooltip: 'Save',
                  icon: const Icon(Icons.recommend, color: Colors.red,size: 28,),
                  onPressed: () {
                    favCtrl.addToFavourites(FavouriteLocation(
                      lat: mapCtrl.lat.value,
                      lng: mapCtrl.lng.value,
                      area: mapCtrl.area.value,
                      pincode: mapCtrl.pincode.value,
                      digipin: mapCtrl.digipin.value,
                    ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Saved to Favourites!")),
                    );
                  },
                ),
                IconButton(
                  tooltip: 'Close',
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => setState(() => _showPopup = false),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),
      appBar: AppBar(
        title: const Text("Select Location", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _currentLocation ?? const LatLng(20.5937, 78.9629), // India center fallback
              zoom: 15,
            ),
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            onMapCreated: (controller) => _mapController = controller,
            onLongPress: _handleLongPress,
            markers: _markers,
          ),
          if (_showPopup) _buildPopup(),
          Positioned(
            bottom: 20,
            right: 20,
            child: FloatingActionButton(
              backgroundColor: Colors.blue,
              child: const Icon(Icons.my_location, color: Colors.white),
              onPressed: () async {
                await _getCurrentLocation();
                if (_currentLocation != null && _mapController != null) {
                  _mapController!.animateCamera(
                    CameraUpdate.newLatLngZoom(_currentLocation!, 15),
                  );
                }
              },
            ),
          )
        ],
      ),
    );
  }
}
