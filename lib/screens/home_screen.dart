import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:weather_app/cubit/weather_cubit.dart';
import 'package:weather_app/screens/search_screen.dart';
import 'package:weather_app/utils/weather_helper.dart';
import 'package:weather_app/weather_model.dart';
import 'package:weather_app/widgets/bottom_widget.dart';
import 'package:weather_app/widgets/day_widget.dart';
import 'package:flutter_animate/flutter_animate.dart' hide ShimmerEffect;
import 'package:weather_app/widgets/faild_api_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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

    return Scaffold(
      backgroundColor: Color(0xFF6ea8eb),
      body: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is WeatherFaild) {
            return FaildApiWidget(state: state);
          }
          final isLoading = state is WeatherLoad;
          final TodyWeatherModel data = state is WeatherSucces
              ? state.currentWeather
              : fakeWeather();
          final dateTime = DateTime.now();
          final height = MediaQuery.of(context).size.height;

          return RefreshIndicator(
            color: Colors.grey[400],
            backgroundColor: Colors.grey[600],
            strokeWidth: 1,
            displacement: 10.5,
            onRefresh: () async {
              await context.read<WeatherCubit>().refreshWeather();
            },
            child: Skeletonizer(
              effect: ShimmerEffect(
                baseColor: Color(0xFF032A78),
                highlightColor: Color(0xFF5085c5),
              ),
              enabled: isLoading,
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: height,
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                                      ? 15
                                                      : mediumPhone
                                                      ? 20
                                                      : 23,
                                                  fontWeight: FontWeight.bold,
                                                  overflow: TextOverflow.fade,
                                                ),
                                              ),
                                            ),
                                            enabled: isLoading,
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
                                            enabled: isLoading,
                                            fadeDuration: Duration(seconds: 1),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          maybeAnimate(
                                            InkWell(
                                              splashColor: Colors.red,
                                              onTap: () {},
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              child: BottomappWidget(
                                                icons: Icons.notifications_on,
                                              ),
                                            ),
                                            enabled: isLoading,
                                            fadeDuration: Duration(seconds: 1),
                                          ),
                                          SizedBox(width: 3),
                                          maybeAnimate(
                                            InkWell(
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        SearchScreen(),
                                                  ),
                                                );
                                              },
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              child: BottomappWidget(
                                                icons: Icons.search,
                                              ),
                                            ),
                                            enabled: isLoading,
                                            fadeDuration: Duration(seconds: 1),
                                          ),
                                        ],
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
                                      enabled: isLoading,
                                      fadeDuration: Duration(seconds: 1),
                                    ),

                                    SizedBox(width: 20),
                                    maybeAnimate(
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,

                                        children: [
                                          Text(
                                            "${data.temperature.toInt()}°",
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
                                      enabled: isLoading,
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
                                          color: Colors.white.withValues(
                                            alpha: 0.3,
                                          ),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Humidity",
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Wind",
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "FeelLike",
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            Text(
                                              "${data.feelLike.toInt()}°",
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
                                  enabled: isLoading,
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
                                  final timeIso = DateTime.parse(
                                    data.hourly[i],
                                  );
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
                                          borderRadius: BorderRadius.circular(
                                            32,
                                          ),
                                          border: timeIso.hour == dateTime.hour
                                              ? Border(
                                                  top: BorderSide(
                                                    width: 3,
                                                    color: Colors.white
                                                        .withValues(alpha: 0.2),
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
                                                  ? Colors.black.withValues(
                                                      alpha: .3,
                                                    )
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
                                      enabled: isLoading,
                                      delayAnimation:
                                          (i < 4 ? i * 100 : i * 20).ms,
                                      fadeDuration: 400.ms,
                                      slideDuration: Duration(
                                        milliseconds: 400,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      Skeleton.replace(
                        child: maybeAnimate(
                          DraggableScrollableSheet(
                            snapAnimationDuration: Duration(milliseconds: 250),
                            snap: true,
                            initialChildSize: smallPhone ? 0.22 : 0.22,
                            minChildSize: 0.22,
                            maxChildSize: smallPhone ? 0.86 : 0.88,
                            builder: (context, scrollController) {
                              return DayWidget(controller: scrollController);
                            },
                          ),
                          enabled: isLoading,
                          slideDuration: 400.ms,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
