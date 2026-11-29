import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/cubit/weather_cubit.dart';
import 'package:weather_app/network/location_service.dart';
import 'package:weather_app/screens/home_screen.dart';

class BoarderScreen extends StatefulWidget {
  const BoarderScreen({super.key});

  @override
  State<BoarderScreen> createState() => _BoarderScreenState();
}

class _BoarderScreenState extends State<BoarderScreen> {
  final controller = PageController();
  int _current = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "images/weathericon.png",
      "Title": "Weather, moment by moment",
      "des":
          "Find out the current temperature, humidity,and wind speed in your location.",
    },
    {
      "image": "images/map.png",
      "Title": "Allow access to location",
      "des":
          "We need your location to automatically show you the weather for where you are. We won't share it with anyone.",
    },
    {
      "image": "images/analytic.png",
      "Title": "Search for any city",
      "des": "Track the weather in your city or any city in the world.",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 50, 79, 111),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: pages.length,
                onPageChanged: (value) => setState(() {
                  _current = value;
                }),
                itemBuilder: (context, index) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            pages[index]["image"]!,
                            width: 200,
                            height: 200,
                          ),
                          SizedBox(height: 24),
                          Text(
                            pages[index]["Title"]!,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.ltr,
                          ),
                          SizedBox(height: 5),
                          Text(
                            pages[index]["des"]!,
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.ltr,
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (index) {
                return AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.all(4),
                  width: _current == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: _current == index
                        ? Color(0xFF031944)
                        : const Color.fromARGB(255, 225, 225, 225),
                  ),
                );
              }),
            ),
            SizedBox(height: 100),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  _current == 2 - 1
                      ? InkWell(
                          borderRadius: BorderRadius.circular(15),
                          onTap: () {
                            controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Container(
                            width: _current == 2 - 1 ? 100 : 0,
                            padding: EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 25,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white60,

                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Text(
                              "Cansel",
                              style: TextStyle(fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : SizedBox(height: 60),
                  SizedBox(height: 60),
                  InkWell(
                    borderRadius: BorderRadius.circular(15),

                    onTap: onMainBottom,
                    child: Container(
                      width: _current == 3 - 1
                          ? MediaQuery.of(context).size.width - 45
                          : 100,

                      padding: EdgeInsets.symmetric(
                        vertical: _current == 2 ? 18 : 10,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF031944),

                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        _current == 2 - 1
                            ? "Aplley"
                            : _current == 3 - 1
                            ? "Welcome"
                            : "Next",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          textBaseline: TextBaseline.ideographic,
                          overflow: TextOverflow.ellipsis,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> onMainBottom() async {
    if (_current == 0) {
      controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
    if (_current == 1) {
      try {
        await LocationService().getCurrentLocation();
        await onBordingDone();
      } catch (e) {
        await Geolocator.openAppSettings();
      }
      controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
    await onBordingDone();
    if (!mounted) return;
    context.read<WeatherCubit>().getWeather();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  Future<void> onBordingDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('boarding_done', true);
  }
}
