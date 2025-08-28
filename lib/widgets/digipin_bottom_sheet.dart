import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DigipinBottomSheet extends StatefulWidget {
  final LatLng position;
  final VoidCallback onSave;

  const DigipinBottomSheet({
    super.key,
    required this.position,
    required this.onSave,
  });

  @override
  State<DigipinBottomSheet> createState() => _DigipinBottomSheetState();
}

class _DigipinBottomSheetState extends State<DigipinBottomSheet> {
  String? address;
  String? pincode;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _getAddressFromLatLng();
  }

  Future<void> _getAddressFromLatLng() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        widget.position.latitude,
        widget.position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        setState(() {
          address = '${place.street}, ${place.locality}, ${place.administrativeArea}';
          pincode = place.postalCode;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        address = 'Address not found';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'DIGIPIN Details',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else ...[
            _buildDetailRow('Address:', address ?? 'Not available'),
            _buildDetailRow('Pincode:', pincode ?? 'Not available'),
            _buildDetailRow('Latitude:', widget.position.latitude.toString()),
            _buildDetailRow('Longitude:', widget.position.longitude.toString()),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(
                        text: 'Address: $address\nPincode: $pincode'));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Copied to clipboard')),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {
                    // Implement share functionality
                  },
                ),
                ElevatedButton(
                  onPressed: widget.onSave,
                  child: const Text('Save as Favorite'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}