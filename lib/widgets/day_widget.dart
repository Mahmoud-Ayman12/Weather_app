import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/weather_cubit.dart';
import 'package:weather_app/utils/weather_helper.dart';
import 'package:weather_app/weather_model.dart';

class DayWidget extends StatefulWidget {
  const DayWidget({super.key, required this.controller});
  final ScrollController controller;

  @override
  State<DayWidget> createState() => _DayWidgetState();
}

class _DayWidgetState extends State<DayWidget> {
  final controllerPage = PageController();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, WeatherState>(
      builder: (context, state) {
        if (state is WeatherSucces) {
          final TodyWeatherModel data = state.currentWeather;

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
                    controller: widget.controller,
                    itemCount: data.dailyMax.length + 1,
                    itemBuilder: (context, i) {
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
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(data.daysOfWeek[i - 1].substring(0, 3)),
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
                                    Icon(Icons.arrow_upward_rounded, size: 15),
                                    Text("${data.dailyMax[i - 1].toInt()}° -"),
                                    Text(" ${data.dailyMin[i - 1].toInt()}°"),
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
                          )
                          .animate(delay: (i < 4 ? i * 100 : i * 65).ms)
                          .fade(duration: 400.ms)
                          .slideY(
                            begin: 0.5,
                            end: 0,
                            duration: 400.ms,
                            curve: Curves.easeOut,
                          );
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 8),
                  ),
                ),
              ],
            ),
          );
        }
        return SizedBox(child: Text("data"));
      },
    );
  }
}
