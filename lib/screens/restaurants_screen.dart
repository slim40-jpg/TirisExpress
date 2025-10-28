import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../data/restaurant_data.dart';
import '../screens/menu_screen.dart';
import 'package:tirisexpress/widgets/logo_widget.dart';

class RestaurantsPage extends StatefulWidget {
  const RestaurantsPage({Key? key}) : super(key: key);

  @override
  State<RestaurantsPage> createState() => _RestaurantsPageState();
}

class _RestaurantsPageState extends State<RestaurantsPage> {
  Position? _userPosition;

  @override
  void initState() {
    super.initState();
    _getUserLocation();
  }

  Future<void> _getUserLocation() async {
    // 1. Check if location services (GPS) are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (mounted) {
        _showLocationDialog(
          'Localisation désactivée',
          'Veuillez activer la localisation dans les paramètres de votre téléphone.',
        );
      }
      return;
    }

    // 2. Check permission
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if (mounted) {
          _showLocationDialog(
            'Autorisation refusée',
            'Veuillez autoriser l\'application à accéder à votre localisation dans les paramètres.',
          );
        }
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if (mounted) {
        _showLocationDialog(
          'Autorisation refusée définitivement',
          'Allez dans les paramètres pour donner l\'accès à votre localisation.',
        );
      }
      return;
    }

    // 3. If everything is OK, get position
    final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      _userPosition = pos;
    });
  }

  void _showLocationDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.pop(context); // close dialog
              // This opens the device's Location Settings page
              await Geolocator.openLocationSettings();
              // Optionally, after returning you can call _getUserLocation() again
              _getUserLocation();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Restaurants"),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final resto = restaurants[index];

          String distanceText = '';
          String deliveryTimeText = '';
          if (_userPosition != null) {
            final distanceKm = calculateDistanceKm(
              _userPosition!.latitude,
              _userPosition!.longitude,
              resto.lat,
              resto.lng,
            );

            distanceText = '${distanceKm.toStringAsFixed(1)} km';

            // Estimated delivery time
            final deliveryTimeMin = calculateDeliveryTime(distanceKm);
            deliveryTimeText = "$deliveryTimeMin min";
          } else {
            deliveryTimeText = "Localisation inconnue"; // fallback
          }

          return Card(
            margin: const EdgeInsets.all(8),
            elevation: 3,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MenuScreen(restaurant: resto),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Image.asset(
                        resto.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 150,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 150,
                            color: Colors.grey[300],
                            child: const Icon(Icons.restaurant,
                                size: 50, color: Colors.grey),
                          );
                        },
                      ),
                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Container(
                          color: Colors.black54,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          child: const Text(
                            "Livraison : 60 MRU",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              resto.name,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            const Row(
                              children: [
                                Icon(Icons.star_border,
                                    size: 16, color: Colors.grey),
                                Icon(Icons.star_border,
                                    size: 16, color: Colors.grey),
                                Icon(Icons.star_border,
                                    size: 16, color: Colors.grey),
                                Icon(Icons.star_border,
                                    size: 16, color: Colors.grey),
                                Icon(Icons.star_border,
                                    size: 16, color: Colors.grey),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(distanceText,
                                style: const TextStyle(fontSize: 14)),
                            Text(deliveryTimeText,
                                style: const TextStyle(fontSize: 14)),
                            Text(
                              resto.deliveryFee,
                              style: const TextStyle(
                                  fontSize: 14, color: Colors.orange),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
