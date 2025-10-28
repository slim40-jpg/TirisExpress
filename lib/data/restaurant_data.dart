// data/restaurant_data.dart
import '../models/restaurant_model.dart';
import 'package:geolocator/geolocator.dart';

final List<Restaurant> restaurants = [
  Restaurant(
    id: 'sahara',
    name: "Restaurant Sahara",
    imageUrl: "assets/images/pizza.jpg",
    lat: 22.7383257,
    lng: -12.4679592,
    deliveryFee: "60 MRU",
  ),
  Restaurant(
    id: 'Orizagura',
    name: "ORIZAGURA",
    imageUrl: "assets/images/napoletana.jpg",
    lat: 22.7401892,
    lng: -12.4719777,

    deliveryFee: "60 MRU",
  ),
  Restaurant(
    id: 'mane',
    name: "El Mane's Eatery",
    imageUrl: "assets/images/tacos.jpg",
    lat: 22.7416484,
    lng: -12.4719439,

    deliveryFee: "60 MRU",
  ),
  Restaurant(
    id: 'smashfood',
    name: "Smash Food",
    imageUrl: "assets/images/pizza-viande-hachee.jpg",
      lat: 22.7401372,
      lng: -12.4716975,

    deliveryFee: "60 MRU"
  ),
  Restaurant(
      id: 'cisse',
      name: "Cisse Restaurant",
      imageUrl: "assets/images/cisse.jpg",
      lat: 22.7399588,
      lng: -12.4719962,

      deliveryFee: "60 MRU"
  ),
  Restaurant(
      id: 'lemneya',
      name: "Lemneya Restaurant",
      imageUrl: "assets/images/lemneya.jpg",
      lat: 22.7347694,
      lng: -12.4727992,

      deliveryFee: "60 MRU"
  ),
  Restaurant(
      id: 'wise',
      name: "Burger Wise",
      imageUrl: "assets/images/wise.jpeg",
      lat: 22.7400193,
      lng: -12.4719962,
      deliveryFee: "60 MRU"
  )
];
double calculateDistanceKm(double startLat, double startLng, double endLat, double endLng) {
  return Geolocator.distanceBetween(startLat, startLng, endLat, endLng) / 1000;
}
int calculateDeliveryTime(double distanceKm, {double speedKmPerHour = 40}) {
  // time in hours = distance / speed
  double timeHours = distanceKm / speedKmPerHour;
  // convert to minutes
  int timeMinutes = (timeHours * 60).ceil();
  return timeMinutes;
}