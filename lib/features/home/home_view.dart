import 'package:flutter/material.dart';

import '../products/presentation/views/product_list_view.dart';
import '../purchase_chart/presentation/views/purchase_chart_view.dart';

/// Bottom navigation between the two tasks.
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [ProductListView(), PurchaseChartView()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) {
          FocusManager.instance.primaryFocus?.unfocus();
          setState(() => _index = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            label: 'Products',
          ),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Chart'),
        ],
      ),
    );
  }
}
