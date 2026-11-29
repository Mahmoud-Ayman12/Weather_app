import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart' hide ShimmerEffect;
import 'package:skeletonizer/skeletonizer.dart';
import 'package:weather_app/network/network_current/wep_servise.dart';
import 'package:weather_app/network/network_search/repo_search.dart';
import 'package:weather_app/network/network_search/search_model.dart';
import 'package:weather_app/network/network_search/wep_search.dart';
import 'package:weather_app/screens/weather_search.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

Widget maybeAnimate(Widget child, {required bool enabled, Duration? delay}) {
  if (enabled) return child;
  return child.animate(delay: delay).fade(duration: 400.ms);
}

class _SearchScreenState extends State<SearchScreen> {
  final List<SearchModel> fakeResults = List.generate(
    5,
    (index) => SearchModel(
      name: BoneMock.words(2),
      country: BoneMock.words(2),
      lat: 0,
      long: 0,
      adminId: '1',
    ),
  );

  final TextEditingController searchController = TextEditingController();
  String query = '';
  Timer? debounce;
  final search = RepoSearch(wepSearch: WepSearch(dio: Dio()));
  List results = [];
  bool isLoad = false;
  final WepServise wepServis = WepServise(Dio());
  List<dynamic> get displayResults => isLoad ? fakeResults : results;
  Future<void> onSearch(String val) async {
    debounce?.cancel();
    if (val.trim().length <= 2) {
      setState(() => results = []);
      return;
    }
    try {
      debounce = Timer(Duration(seconds: 1), () async {
        setState(() => isLoad = true);
        final data = await search.getSearchRuslts(val.trim());
        if (!mounted) return;
        setState(() {
          results = data;
          print(results.length);
          isLoad = false;
        });
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoad = false);
      print(e);
    }
  }

  @override
  void dispose() {
    debounce?.cancel();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Color(0xFF4D77A5),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Color(0xFF15417d),
                  border: Border(
                    top: BorderSide(width: 1, color: Color(0xFF031944)),
                    left: BorderSide(width: 1, color: Color(0xFF031944)),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withValues(alpha: .2),
                      offset: Offset(1, 1),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),
              SizedBox(),
            ],
          ),
          backgroundColor: Color(0xFF4D77A5),
        ),

        body: Column(
          children: [
            SizedBox(height: 5),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30),
              child: TextField(
                cursorColor: Colors.grey,
                style: TextStyle(color: Colors.white),
                controller: searchController,
                autofocus: false,
                onChanged: onSearch,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      width: 2,
                      color: Colors.white.withValues(alpha: .2),
                    ),
                    gapPadding: 1,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 2,
                      color: Colors.white.withValues(alpha: .2),
                    ),
                    borderRadius: BorderRadius.circular(25),
                    gapPadding: 1,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: Colors.white.withValues(alpha: .2),
                    ),
                    gapPadding: 0,
                  ),
                  fillColor: Color(0xFF15417d),
                  filled: true,
                  hint: Text(
                    "Search For a city or airport",
                    style: TextStyle(color: Colors.grey),
                  ),
                  contentPadding: EdgeInsets.zero,
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                ),
              ),
            ),
            SizedBox(height: 15),
            if (results.isNotEmpty || isLoad)
              Expanded(
                child: Skeletonizer(
                  effect: ShimmerEffect(
                    baseColor: Color(0xFF032A78),
                    highlightColor: Color(0xFF5085c5),
                  ),
                  enabled: isLoad,
                  child: ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount: displayResults.length,
                    itemBuilder: (context, i) {
                      final SearchModel city = displayResults[i];
                      return InkWell(
                        onTap: () async {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => WeatherSearch(city: city),
                            ),
                          );
                        },
                        child: maybeAnimate(
                          Container(
                            height: 60,
                            padding: EdgeInsets.only(
                              top: 10,
                              left: 20,
                              right: 20,
                              bottom: 10,
                            ),
                            margin: EdgeInsets.symmetric(
                              vertical: 5,
                              horizontal: 20,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFF031944),

                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Center(
                              child: Text(
                                "${city.name} - ${city.country}",
                                style: TextStyle(
                                  fontSize: 18,
                                  height: 1,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          enabled: isLoad,
                          delay: (i * 50).ms,
                        ),
                      );
                    },
                  ),
                ),
              ),
            if (results.isEmpty && isLoad == false)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 100),
                    Image.asset(
                      'images/analytic.png',
                      height: 100,
                      width: 100,
                      fit: BoxFit.contain,
                    ),
                    Text(
                      "Search City",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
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
}
