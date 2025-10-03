import 'package:flutter/material.dart';
import 'package:weather_app/SpecialText.dart';

class SpecialContainer extends StatelessWidget {
  final String image;
  final String header;
  final String leading;

  const SpecialContainer(
      {this.image = 'assets/images/humidity.png',
      this.header = "",
      this.leading = ""});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 180,
      child: Column(
        children: [
          Container(
            width: 100,
            height: 80,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(image)),
            ),
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: SpecialText(
                text: header,
                fontSize: 18,
              ),
            ),
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: SpecialText(
                text: leading,
                color: Colors.white.withOpacity(0.8),
                fontSize: 15,
              ),
            ),
          )
        ],
      ),
    );
  }
}
