import 'package:geocoding/geocoding.dart';

class CountryName {
  Future<Placemark> countryName(double lat, double long) async {
    final Geocoding geocoding = Geocoding();
    final placemarks = await geocoding.placemarkFromCoordinates(lat, long);

    return placemarks.first;
  }
}
