import 'package:flutter/material.dart';

class TripleBannerSection extends StatelessWidget {
  final String topImage;
  final String topText;

  final String middleLeftText;
  final Color middleLeftBgColor;

  final String middleRightImage;

  final String bottomLeftImage;
  final String bottomLeftText;

  const TripleBannerSection({
    super.key,
    required this.topImage,
    required this.topText,
    required this.middleLeftText,
    this.middleLeftBgColor = Colors.white,
    required this.middleRightImage,
    required this.bottomLeftImage,
    required this.bottomLeftText,
  });

  Widget buildImageBlock({
    required String image,
    required String text,
    double height = 187,
  }) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.all(16),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 34,
          fontFamily: 'metropolis',
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildTextBlock({
    required String text,
    double height = 187,
    Color bgColor = Colors.white,
  }) {
    return Container(
      height: height,
      width: double.infinity,
      color: bgColor,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.all(16),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 34,
          color: Colors.red,
          fontFamily: 'metropolis',
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget buildRightImageOnly({required String image, double height = 187}) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildImageBlock(image: topImage, text: topText, height: 366),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  buildTextBlock(
                    text: middleLeftText,
                    bgColor: middleLeftBgColor,
                    height: 187,
                  ),
                  buildImageBlock(
                    image: bottomLeftImage,
                    text: bottomLeftText,
                    height: 187,
                  ),
                ],
              ),
            ),

            SizedBox(
              width: 180,
              height: 374,
              child: buildRightImageOnly(image: middleRightImage, height: 374),
            ),
          ],
        ),
      ],
    );
  }
}
