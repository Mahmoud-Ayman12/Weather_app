import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart' hide ShimmerEffect;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:weather_app/cubit/weather_cubit.dart';
import 'package:weather_app/network/network_search/search_model.dart';
import 'package:weather_app/utils/weather_helper.dart';
import 'package:weather_app/weather_model.dart';

class WeatherSearch extends StatefulWidget {
  final SearchModel city;
  const WeatherSearch({super.key, required this.city});

  @override
  State<WeatherSearch> createState() => _WeatherSearchState();
}

class _WeatherSearchState extends State<WeatherSearch> {
  late Future<TodyWeatherModel> future;

  TodyWeatherModel fakeWeather() {
    return TodyWeatherModel(
      temperature: 20,
      humidity: 50,
      feelLike: 30,
      windSpeed: 5,
      lat: 0,
      long: 0,
      countryName: Placemark(
        locality: 'Loading city',
        country: 'Loading country',
      ),
      hourly: List.generate(
        24,
        (i) => DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
          i,
        ).toIso8601String(),
      ),
      hourlyTemperature: List.filled(24, 25.0),
      dailyMax: List.filled(7, 30),
      daysOfWeek: [
        'Monday',
        'Tuesday',
        'Wednesday',
        'Thursday',
        'Friday',
        'Saturday',
        'Sunday',
      ],
      dailyMin: List.filled(7, 30),
      currentWeatherCode: 0,
      hourlyWeatherCode: List.filled(24, 0),
      dailyWeatherCode: List.filled(7, 0),
      isDayCurrent: 1,
      isDayHourly: List.filled(24, 0),
    );
  }

  @override
  void initState() {
    super.initState();
    future = context.read<WeatherCubit>().repo.getWeatherTodyResults(
      widget.city.lat,
      widget.city.long,
    );
  }

  Widget maybeAnimate(
    Widget child, {
    required bool enabled,
    Duration? delayAnimation,
    Duration? fadeDuration,
    Duration? slideDuration,
  }) {
    if (enabled) return child;
    return child
        .animate(delay: delayAnimation)
        .fade(duration: fadeDuration)
        .slideY(
          duration: slideDuration ?? 0.ms,
          begin: .5,
          end: 0,
          curve: Curves.easeOut,
        );
  }

  @override
  Widget build(BuildContext context) {
    bool smallPhone = MediaQuery.of(context).size.width <= 320;
    bool mediumPhone = MediaQuery.of(context).size.width <= 375;
    List<String> months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final dateTime = DateTime.now();

    return Scaffold(
      backgroundColor: Color(0xFF6ea8eb),
      body: FutureBuilder(
        future: future,
        builder: (context, snapshot) {
          bool isLoad =
              snapshot.connectionState != ConnectionState.done ||
              !snapshot.hasData;
          if (snapshot.connectionState == ConnectionState.waiting) {
            isLoad = true;
          }
          if (snapshot.hasError) {
            print("error is :${snapshot.error}");
          }
          final TodyWeatherModel data = isLoad == true
              ? fakeWeather()
              : snapshot.data!;
          return Skeletonizer(
            effect: ShimmerEffect(
              baseColor: Color(0xFF032A78),
              highlightColor: Color(0xFF5085c5),
            ),
            enabled: isLoad,
            child: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 8),
                      padding: EdgeInsets.all(15),
                      height: smallPhone
                          ? MediaQuery.of(context).size.height - 300
                          : MediaQuery.of(context).size.height - 350,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF5085c5), Color(0xFF021a49)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(40),
                          bottomRight: Radius.circular(40),
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            margin: EdgeInsets.only(
                              left: 20,
                              right: 20,
                              top: 30,
                              bottom: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    maybeAnimate(
                                      Container(
                                        width: smallPhone
                                            ? 150
                                            : mediumPhone
                                            ? 200
                                            : 250,
                                        child: Text(
                                          "${data.countryName.locality}, ${data.countryName.country}",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: smallPhone
                                                ? 12
                                                : mediumPhone
                                                ? 20
                                                : 23,
                                            fontWeight: FontWeight.bold,
                                            overflow: TextOverflow.fade,
                                          ),
                                        ),
                                      ),
                                      enabled: isLoad,
                                      fadeDuration: Duration(seconds: 1),
                                    ),

                                    maybeAnimate(
                                      Text(
                                        "${data.daysOfWeek[dateTime.weekday - 1]}, ${months[dateTime.month - 1]} ${dateTime.year.toString().substring(2)}",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                        ),
                                      ),
                                      enabled: isLoad,
                                      fadeDuration: Duration(seconds: 1),
                                    ),
                                  ],
                                ),
                                maybeAnimate(
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Color(0xFF15417d),
                                      border: Border(
                                        top: BorderSide(
                                          width: 1,
                                          color: Color(0xFF031944),
                                        ),
                                        left: BorderSide(
                                          width: 1,
                                          color: Color(0xFF031944),
                                        ),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.white.withValues(
                                            alpha: .2,
                                          ),
                                          offset: Offset(1, 1),
                                        ),
                                      ],
                                    ),
                                    child: Skeleton.shade(
                                      child: IconButton(
                                        onPressed: () => Navigator.pop(context),
                                        icon: Icon(
                                          Icons.arrow_back,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  enabled: isLoad,
                                  fadeDuration: Duration(seconds: 1),
                                ),
                              ],
                            ),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              maybeAnimate(
                                Image.asset(
                                  WeatherHelper.image(
                                    data.currentWeatherCode,
                                    data.isDayCurrent,
                                  ),
                                  fit: BoxFit.cover,
                                  width: smallPhone ? 150 : 200,
                                  height: smallPhone ? 150 : 200,
                                ),
                                enabled: isLoad,
                                fadeDuration: Duration(seconds: 1),
                              ),
                              SizedBox(width: 20),
                              maybeAnimate(
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,

                                  children: [
                                    Text(
                                      "${data.temperature.round()}°",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 45,
                                        fontWeight: FontWeight.bold,
                                        height: 1,
                                      ),
                                    ),

                                    Text(
                                      WeatherHelper.text(
                                        data.currentWeatherCode,
                                      ),
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                                enabled: isLoad,
                                fadeDuration: Duration(seconds: 1),
                              ),
                            ],
                          ),
                          Spacer(),
                          maybeAnimate(
                            Container(
                              width: double.infinity,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Color(0xFF04214e),
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withValues(alpha: 0.3),
                                    blurRadius: 10,
                                    spreadRadius: .5,
                                    blurStyle: BlurStyle.inner,
                                    offset: Offset(1, 1),
                                  ),
                                ],
                                border: Border(
                                  top: BorderSide(
                                    width: 2.5,
                                    color: Color(0xFF031944),
                                  ),
                                  left: BorderSide(
                                    width: 2.5,
                                    color: Color(0xFF031944),
                                  ),
                                ),
                              ),

                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Humidity",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      Text(
                                        "${data.humidity}%",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Wind",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      Text(
                                        "${data.windSpeed.round()} Km/h",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),

                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "FeelLike",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      Text(
                                        "${data.feelLike.round()}°",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            enabled: isLoad,
                            fadeDuration: Duration(seconds: 1),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 135,
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 24,
                          itemBuilder: (context, i) {
                            final timeIso = DateTime.parse(data.hourly[i]);
                            final isNow = timeIso.hour == dateTime.hour;
                            return Align(
                              child: maybeAnimate(
                                Container(
                                  margin: EdgeInsets.only(
                                    left: isNow ? 0 : 5,
                                    right: isNow ? 0 : 5,
                                    top: 10,
                                    bottom: 10,
                                  ),
                                  height: isNow ? 140 : 108,
                                  width: isNow ? 65 : 60,
                                  padding: EdgeInsets.only(
                                    top: 10,
                                    bottom: 10,
                                    right: 10,
                                    left: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: timeIso.hour == dateTime.hour
                                        ? Color(0xFF88b8f3)
                                        : Color(0xFF5085c5),
                                    borderRadius: BorderRadius.circular(32),
                                    border: timeIso.hour == dateTime.hour
                                        ? Border(
                                            top: BorderSide(
                                              width: 3,
                                              color: Colors.white.withValues(
                                                alpha: 0.2,
                                              ),
                                            ),
                                          )
                                        : Border(
                                            top: BorderSide(
                                              color: Color(0xFF031944),
                                            ),
                                            left: BorderSide(
                                              color: Color(0xFF031944),
                                            ),
                                          ),

                                    boxShadow: [
                                      BoxShadow(
                                        offset: isNow
                                            ? Offset(0, 2)
                                            : Offset(1, 2),
                                        blurRadius: isNow ? 1 : 0,
                                        color: isNow
                                            ? Colors.black.withValues(alpha: .3)
                                            : Colors.white.withValues(
                                                alpha: .3,
                                              ),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        isNow
                                            ? 'Now'
                                            : "${timeIso.hour.toString().padLeft(2, '0')}:${timeIso.minute.toString().padLeft(2, '0')}",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: isNow
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                      Image.asset(
                                        WeatherHelper.image(
                                          data.hourlyWeatherCode[i],
                                          data.isDayHourly[i],
                                        ),
                                        height: 35,
                                        width: 35,
                                        fit: BoxFit.contain,
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "${data.hourlyTemperature[i].round().toString()}°",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: isNow
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          fontSize: isNow ? 18 : 14,
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                    ],
                                  ),
                                ),
                                enabled: isLoad,
                                delayAnimation: (i < 4 ? i * 100 : i * 20).ms,
                                fadeDuration: 400.ms,
                                slideDuration: Duration(milliseconds: 400),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                maybeAnimate(
                  DraggableScrollableSheet(
                    snapAnimationDuration: Duration(milliseconds: 250),
                    snap: true,
                    initialChildSize: smallPhone ? 0.22 : 0.22,
                    minChildSize: 0.22,
                    maxChildSize: smallPhone ? 0.86 : 0.88,
                    builder: (context, scrollController) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                        ),
                        padding: EdgeInsets.only(top: 16, left: 16, right: 16),

                        child: Column(
                          spacing: 0,

                          children: [
                            Container(
                              width: 80,
                              height: 5,
                              decoration: BoxDecoration(
                                color: Colors.grey,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            SizedBox(height: 10),
                            Expanded(
                              child: ListView.separated(
                                padding: EdgeInsets.zero,
                                controller: scrollController,
                                itemCount: data.dailyMax.length + 1,
                                itemBuilder: (context, i) {
                                  ;
                                  if (i == 0) {
                                    return Column(
                                      children: [
                                        Text(
                                          "7-Day Forecast",
                                          style: TextStyle(
                                            fontSize: 19,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                  return Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                    child: maybeAnimate(
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            data.daysOfWeek[i - 1].substring(
                                              0,
                                              3,
                                            ),
                                          ),
                                          Image.asset(
                                            WeatherHelper.image(
                                              data.dailyWeatherCode[i - 1],
                                              1,
                                            ),
                                            width: 50,
                                            height: 50,
                                            fit: BoxFit.contain,
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.arrow_upward_rounded,
                                                size: 15,
                                              ),
                                              Text(
                                                "${data.dailyMax[i - 1].round()}° -",
                                              ),
                                              Text(
                                                " ${data.dailyMin[i - 1].round()}°",
                                              ),
                                              Icon(
                                                Icons.arrow_downward_rounded,
                                                size: 15,
                                              ),
                                            ],
                                          ),
                                          Text(
                                            WeatherHelper.text(
                                              data.dailyWeatherCode[i - 1],
                                            ),

                                            style: TextStyle(fontSize: 12),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                      enabled: isLoad,
                                      fadeDuration: 400.ms,
                                      delayAnimation: (i * 50).ms,
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) =>
                                    SizedBox(height: 8),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  enabled: isLoad,
                  slideDuration: 400.ms,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
