import 'package:flutter/material.dart';

import '../widgets/purchase_chart_widget.dart';

class PurchaseChartView extends StatelessWidget {
  const PurchaseChartView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF1F1F1),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: PurchaseChartWidget(),
          ),
        ),
      ),
    );
  }
}
