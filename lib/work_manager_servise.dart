import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weather_app/local_notification_service.dart';
import 'package:weather_app/network/location_service.dart';
import 'package:weather_app/network/network_current/country_name.dart';
import 'package:weather_app/network/network_current/repo.dart';
import 'package:weather_app/network/network_current/wep_servise.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void callTasks() {
  Workmanager().executeTask((taskName, inputData) async {
    try {
      await LocalNotificationService.init();
      final saved = await LocationService().getSavedLocation();
      if (saved == null) return true;
      final repo = Repo(WepServise(Dio()), ce: CountryName());
      final data = await repo.getWeatherTodyResults(saved.lat, saved.long);
      await LocalNotificationService.scheduledNotification(
        data.countryName.locality.toString(),
        data.countryName.country.toString(),
        data.temperature,
        data.currentWeatherCode,
        data.isDayCurrent,
      );
      return Future.value(true);
    } catch (e) {
      log("error is : $e");
      return Future.value(false);
    }
  });
}

class WorkManagerServise {
  Future<void> register() async {
    await Workmanager().registerPeriodicTask(
      "id1",
      "Daily forcase",
      frequency: Duration(days: 1),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    );
  }

  Future<void> init() async {
    await Workmanager().initialize(callTasks);
    await register();
  }
}
