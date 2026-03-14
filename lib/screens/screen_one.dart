import 'package:flutter/material.dart';
import 'package:space/core/app_assets/app_assets.dart';
import 'package:space/core/color/app_color.dart';
import 'package:space/core/style/app_style.dart';
import 'package:space/screens/screen-two.dart';

class ScreenOne extends StatefulWidget {
  const ScreenOne({super.key});

  @override
  State<ScreenOne> createState() => _ScreenOneState();
}

class _ScreenOneState extends State<ScreenOne> {
  int currentIndex = 0;
  final List<String> image = [
    AppAssets.earth,
    AppAssets.jupiter,
    AppAssets.mars,
    AppAssets.mercury,
    AppAssets.neptune,
    AppAssets.saturn,
    AppAssets.sun,
    AppAssets.uranus,
    AppAssets.venus,
  ];
  List<String> planetName = [
    "Earth",
    "Jupiter",
    "Mars",
    "Mercury",
    "Neptune",
    "Saturn",
    "Sun",
    "Uranus",
    "Venus",
  ];

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: AppColor.black,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: Image.asset(AppAssets.app_bar),
          ),
          Positioned(
            top: 60,
            right: 0,
            left: 170,
            child: Text('Explore', style: AppStyle.fount24BoldWhite),
          ),
          Positioned(
            top: 200,
            child: Text(
              "Which planet \nWould you like to explore?",
              style: AppStyle.fount24BoldWhite,
            ),
          ),
          Positioned(
            bottom: 170,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                image[currentIndex],
                key: ValueKey(currentIndex),
                height: 500,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            left: -15,
            right: -15,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 30),
              height: 200,
              color: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: AppColor.red,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColor.white),
                      onPressed: () {
                        setState(() {
                          if (currentIndex > 0) currentIndex--;
                        });
                      },
                    ),
                  ),
                  Text(
                    planetName[currentIndex],
                    style: AppStyle.fount24BoldWhite,
                  ),
                  CircleAvatar(
                    backgroundColor: AppColor.red,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_forward,
                        color: AppColor.white,
                      ),
                      onPressed: () {
                        setState(() {
                          if (currentIndex < image.length - 1) currentIndex++;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 5,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  exploreButton(
                    context,
                    planetName[currentIndex],
                    image[currentIndex],
                    currentIndex,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

ElevatedButton exploreButton(
  BuildContext context,
  String planet,
  String planetImage,
  int index,
) => ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ScreenTwo(planetImage: planetImage, planet: planet),
      ),
    );
  },
  style: ElevatedButton.styleFrom(backgroundColor: AppColor.red),
  child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 18),
    child: Row(
      children: [
        Text(
          "Explore $planet",
          key: ValueKey(index),
          style: AppStyle.fount20SemiBoldWhite,
        ),
        const Spacer(),
        const Icon(Icons.arrow_forward, color: AppColor.white, size: 30),
      ],
    ),
  ),
);
