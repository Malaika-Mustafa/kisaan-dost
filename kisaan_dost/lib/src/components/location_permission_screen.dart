import 'package:flutter/material.dart';
import 'package:kisaan_dost/src/core/services/location_service/location_services.dart';

class LocationPermissionScreen extends StatelessWidget {
  final VoidCallback onPermissionGranted;
  const LocationPermissionScreen({
    super.key,
    required this.onPermissionGranted,
  });

  Future<void> _requestPermission(BuildContext context) async {
    final granted = await LocationService.handlePermission();
    if (granted) {
      onPermissionGranted();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "براہ کرم مقام کی اجازت دیں تاکہ ہم آپ کے علاقے کا موسم دکھا سکیں۔",
            textDirection: TextDirection.rtl,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, size: 100, color: Colors.green),
              const SizedBox(height: 20),
              const Text(
                " مقام کی اجازت درکار ہے",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 12),
              const Text(
                "آپ کو مقامی مواد فراہم کرنے کے لیے، کسان دوست کو آپ کے ڈیوائس کے محل وقوع تک رسائی درکار ہے۔",
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => _requestPermission(context),
                icon: const Icon(Icons.my_location, color: Colors.white),
                label: const Text(
                  "اجازت دیں",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
