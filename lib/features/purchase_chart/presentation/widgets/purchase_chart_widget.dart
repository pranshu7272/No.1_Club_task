import 'package:flutter/material.dart';

import 'purchase_chart_painter.dart';

/// Scales the chart uniformly to fit phones and tablets.
class PurchaseChartWidget extends StatelessWidget {
  const PurchaseChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: AspectRatio(
        aspectRatio: PurchaseChartPainter.designSize.aspectRatio,
        child: Semantics(
          label:
              'Purchase breakup by year. Stacked columns for 2018, 2019 '
              'and 2020, increasing each year.',
          child: const CustomPaint(painter: PurchaseChartPainter()),
        ),
      ),
    );
  }
}
