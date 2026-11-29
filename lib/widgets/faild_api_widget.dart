import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/weather_cubit.dart';

class FaildApiWidget extends StatelessWidget {
  const FaildApiWidget({super.key, this.state});
  final state;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          color: Color(0xFF032A78).withValues(alpha: .3),
        ),
        Center(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border(
                bottom: BorderSide(
                  width: 2,
                  color: Color(0xFF032A78).withValues(alpha: 0.4),
                ),
                right: BorderSide(
                  width: 2,
                  color: Color(0xFF032A78).withValues(alpha: 0.4),
                ),
              ),
              color: Color.fromARGB(255, 48, 96, 193),
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, -2),
                  blurRadius: 1,
                  spreadRadius: 1,
                  color: Colors.white.withValues(alpha: .3),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  state.error.errorIcon,
                  color: Color.fromARGB(255, 87, 22, 17),
                  size: 40,
                ),
                Text(
                  state.error.errorMasseg,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  state.error.discription,
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Container(
                  height: 40,
                  width: 150,

                  decoration: BoxDecoration(
                    color: Color(0xFF032A78).withValues(alpha: .8),
                    borderRadius: BorderRadius.circular(10),
                    border: Border(
                      bottom: BorderSide(
                        width: 1,
                        color: Colors.white.withValues(alpha: 0.4),
                      ),
                      right: BorderSide(
                        width: 1,
                        color: Colors.white.withValues(alpha: 0.4),
                      ),
                    ),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(-1, -1),
                        color: Color(0xFF011234),
                        blurRadius: 0,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: MaterialButton(
                    focusColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    onPressed: () {
                      context.read<WeatherCubit>().getWeather();
                    },
                    child: Text(
                      "Restart",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ).animate().shakeX().shakeY(),
        ),
      ],
    );
  }
}
