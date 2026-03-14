import 'package:flutter/material.dart';
import 'package:space/core/style/app_style.dart';

import '../core/app_assets/app_assets.dart';
import '../core/color/app_color.dart';

class ScreenTwo extends StatelessWidget {
  final String planetImage;
  final String planet;

  const ScreenTwo({super.key, required this.planetImage, required this.planet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: Stack(
        children: [
          Positioned(
            top: 50,
            right: 300,
            left: 0,
            child: CircleAvatar(
              backgroundColor: AppColor.red,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColor.white),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
          Image.asset(
            AppAssets.app_bar,
            height: 500,
            width: 400,
            alignment: Alignment.topCenter,
          ),
          Container(color: AppColor.black.withOpacity(0.4)),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 150,
              alignment: Alignment.center,
              child: Text(
                "$planet",
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(
                  planetImage,
                  height: 800,
                  width: 600,
                  fit: BoxFit.scaleDown,
                ),
                Text('About', style: AppStyle.fount24BoldWhite),
                Text(
                  'Earth is the only known planet in the universe that supports life. '
                  'Its unique combination of factors, including liquid water, a breathable atmosphere, '
                  'and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. '
                  'Earths magnetic field protects it from harmful solar radiation, '
                  'and its atmosphere helps to regulate temperature and weather patterns',
                  style: AppStyle.fount16NormalWhite,
                ),
                SizedBox(),
                Text(
                  'Distance from Sun (km) : 149598026',
                  style: AppStyle.fount16NormalWhite.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Length of Day (hours) : 23.93',
                  style: AppStyle.fount16NormalWhite.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Orbital Period (Earth years) : 1',
                  style: AppStyle.fount16NormalWhite.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Radius (km) : 6371',
                  style: AppStyle.fount16NormalWhite.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Mass (kg) : 5.972 × 10²⁴',
                  style: AppStyle.fount16NormalWhite.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Gravity (m/s²) : 9.81',
                  style: AppStyle.fount16NormalWhite.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Surface Area (km²) : 5.10 × 10⁸',
                  style: AppStyle.fount16NormalWhite.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
