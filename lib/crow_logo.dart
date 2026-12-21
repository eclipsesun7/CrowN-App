
import 'package:flutter/material.dart';
import '../../app_colors.dart';

class CrowLogo extends StatelessWidget {
  final bool showWhiteBackground;
  final double pixelSize;

  const CrowLogo({
    super.key,
    this.showWhiteBackground = true,
    this.pixelSize = 15,
  });

  @override
  Widget build(BuildContext context) {
    const pixels = <List<int>>[
      [0, 0, 0, 1, 1, 0, 0, 0],
      [0, 0, 1, 2, 1, 1, 0, 0],
      [0, 1, 2, 2, 2, 1, 1, 0],
      [1, 2, 2, 2, 2, 2, 1, 3],
      [0, 1, 2, 2, 2, 2, 1, 0],
      [0, 0, 1, 2, 2, 1, 0, 0],
      [0, 1, 0, 1, 1, 0, 1, 0],
      [1, 0, 0, 0, 0, 0, 0, 1],
    ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: showWhiteBackground
            ? Colors.white
            : Colors.transparent,
        border: showWhiteBackground
            ? Border.all(
                color: crownPurple,
                width: 3,
              )
            : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: pixels.map((line) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: line.map((pixel) {
              Color color;

              switch (pixel) {
                case 1:
                  color = crownPurple;
                  break;
                case 2:
                  color = crownBlack;
                  break;
                case 3:
                  color = crownOrange;
                  break;
                default:
                  color = Colors.transparent;
              }

              return Container(
                width: pixelSize,
                height: pixelSize,
                margin: const EdgeInsets.all(1),
                color: color,
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
