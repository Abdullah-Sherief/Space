// import 'package:flutter/material.dart';
// import 'package:space/core/color/app_color.dart';
// import 'package:space/core/style/app_style.dart';
//
// class ExploreButton extends StatelessWidget {
//   final VoidCallback onPressed;
//   final String? planetName;
//
//   const ExploreButton({
//     super.key,
//     required this.onPressed,
//     this.planetName,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: onPressed,
//       child: Text(
//         planetName == null ? "Explore" : "Explore $planetName",
//       ),
//     );
//   }
// }
// class ExploreButton extends StatelessWidget {
//   final String text;
//   final Color textColor;
//   final Color backGroundColor;
//   final VoidCallback onPressed;
//   final String? planetName;
//
//   const ExploreButton({
//     super.key,
//     required this.text,
//     required this.onPressed,
//     this.textColor = AppColor.white,
//     this.backGroundColor = AppColor.red,
//     this.planetName,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: onPressed,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: backGroundColor,
//         padding: const EdgeInsets.symmetric(vertical: 18),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(29)),
//       ),
//       child: Row(
//         children: [
//           Text(
//             text,
//             style: AppStyle.fount20SemiBoldWhite.copyWith(color: textColor),
//           ),
//           const Spacer(),
//           const Icon(Icons.arrow_forward, color: Colors.white),
//         ],
//       ),
//     );
//   }
// }
