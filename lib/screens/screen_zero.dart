import 'package:flutter/material.dart';
import 'package:space/core/app_assets/app_assets.dart';
import 'package:space/core/color/app_color.dart';
import 'package:space/core/style/app_style.dart';
import 'package:space/screens/screen_one.dart';

class ScreenZero extends StatefulWidget {
  const ScreenZero({super.key});

  @override
  State<ScreenZero> createState() => _ScreenZeroState();
}

class _ScreenZeroState extends State<ScreenZero> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: AppColor.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.screen_zero, fit: BoxFit.cover),
          ),
          Container(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Explore\nThe\nUniverse',
                    style: AppStyle.fount24BoldWhite.copyWith(fontSize: 48),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [exploreButton(context)],
            ),
          ),
        ],
      ),
    );
  }
}

ElevatedButton exploreButton(BuildContext context) => ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ScreenOne()),
    );
  },
  style: ElevatedButton.styleFrom(backgroundColor: AppColor.red),
  child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 18),
    child: Row(
      children: [
        Text("Explore", style: AppStyle.fount20SemiBoldWhite),
        Spacer(),
        Icon(Icons.arrow_forward, color: AppColor.white, size: 30),
      ],
    ),
  ),
);
