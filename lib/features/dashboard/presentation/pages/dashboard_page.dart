import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../core/managers/asset_manager.dart';
import '../../../../core/managers/color_manager.dart';
import '../../../../core/managers/dimension_manager.dart';
import '../../../../core/managers/radius_manager.dart';
import '../../../../core/managers/spacing_manager.dart';
import '../../../../core/managers/typography_manager.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    _HomeScreen(),
    _PlaceholderScreen(title: 'Inventory Module'),
    _PlaceholderScreen(title: 'Reports & Analytics'),
    _PlaceholderScreen(title: 'POS (Point of Sale)'),
    _PlaceholderScreen(title: 'Settings'),
  ];

  final List<_NavItem> _navItems = const [
    _NavItem(
      unselectedAsset: '${AssetManager.imagesPath}/nav-assets/dashboard.png',
      selectedAsset:
          '${AssetManager.imagesPath}/nav-assets/dashboard-selected.png',
      label: 'Home',
    ),
    _NavItem(
      unselectedAsset: '${AssetManager.imagesPath}/nav-assets/products.png',
      selectedAsset:
          '${AssetManager.imagesPath}/nav-assets/products-selected.png',
      label: 'Inventory',
    ),
    _NavItem(
      unselectedAsset: '${AssetManager.imagesPath}/nav-assets/reports.png',
      selectedAsset:
          '${AssetManager.imagesPath}/nav-assets/reports-selected.png',
      label: 'Reports',
    ),
    _NavItem(
      unselectedAsset: '${AssetManager.imagesPath}/nav-assets/pos.png',
      selectedAsset: '${AssetManager.imagesPath}/nav-assets/pos-selected.png',
      label: 'POS',
    ),
    _NavItem(
      unselectedAsset: '${AssetManager.imagesPath}/nav-assets/more.png',
      selectedAsset: '${AssetManager.imagesPath}/nav-assets/more-selected.png',
      label: 'Settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.backgroundLight,
      appBar: AppBar(
        title: Text(
          _getAppBarTitle(_currentIndex),
          style: TypographyManager.getHeadlineMedium(color: ColorManager.black),
        ),
        backgroundColor: ColorManager.surfaceLight,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Screen body with bottom padding to avoid overlap with floating nav bar
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 90.0),
              child: _screens[_currentIndex],
            ),
          ),
          // Floating Bottom Navigation Bar (rendered as overlay stack to prevent Scaffold SnackBar assertions)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              margin: const EdgeInsets.fromLTRB(
                SpacingManager.huge,
                0,
                SpacingManager.huge,
                SpacingManager.huge,
              ),
              padding: const EdgeInsets.all(SpacingManager.xs),
              decoration: const BoxDecoration(color: ColorManager.transparent),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(_navItems.length, (index) {
                  final isSelected = _currentIndex == index;
                  final item = _navItems[index];
                  return GestureDetector(
                    onTap: () => setState(() => _currentIndex = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 16.0,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? ColorManager.black
                            : ColorManager.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: ColorManager.black.withValues(
                                    alpha: 0.15,
                                  ),
                                  blurRadius: 8.0,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                        border: isSelected
                            ? null
                            : Border.all(
                                color: ColorManager.borderLight,
                                width: 1.0,
                              ),
                      ),
                      child: Center(
                        child: Image.asset(
                          isSelected
                              ? item.selectedAsset
                              : item.unselectedAsset,
                          width: 20.0,
                          height: 20.0,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getAppBarTitle(int index) {
    switch (index) {
      case 0:
        return 'Dashboard Overview';
      case 1:
        return 'Inventory Management';
      case 2:
        return 'Reports';
      case 3:
        return 'Point of Sale (POS)';
      case 4:
        return 'Application Settings';
      default:
        return 'Dashboard';
    }
  }
}

class _NavItem {
  final String unselectedAsset;
  final String selectedAsset;
  final String label;

  const _NavItem({
    required this.unselectedAsset,
    required this.selectedAsset,
    required this.label,
  });
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  @override
  Widget build(BuildContext context) {
    final List<_ChartData> chartData = [
      _ChartData('Mon', 42),
      _ChartData('Tue', 56),
      _ChartData('Wed', 38),
      _ChartData('Thu', 72),
      _ChartData('Fri', 85),
      _ChartData('Sat', 94),
      _ChartData('Sun', 68),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(SpacingManager.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(SpacingManager.xxl),
            decoration: BoxDecoration(
              color: ColorManager.black,
              borderRadius: RadiusManager.borderLarge,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to IMS Dashboard',
                  style: TypographyManager.getDisplaySmall(
                    color: ColorManager.white,
                  ),
                ),
                const SizedBox(height: SpacingManager.sm),
                Text(
                  'Here is your live business performance and analytics.',
                  style: TypographyManager.getBodyMedium(
                    color: ColorManager.darkGrey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: SpacingManager.xxl),
          Text(
            'Weekly Sales & Activity',
            style: TypographyManager.getHeadlineSmall(
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: SpacingManager.md),
          // Syncfusion Chart Integration
          Container(
            height: 320.0,
            padding: const EdgeInsets.all(SpacingManager.md),
            decoration: BoxDecoration(
              color: ColorManager.surfaceLight,
              borderRadius: RadiusManager.borderLarge,
              border: Border.all(color: ColorManager.borderLight),
            ),
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(),
              title: ChartTitle(text: 'Sales Performance (Units)'),
              legend: Legend(isVisible: true),
              tooltipBehavior: TooltipBehavior(enable: true),
              series: <CartesianSeries<_ChartData, String>>[
                LineSeries<_ChartData, String>(
                  dataSource: chartData,
                  xValueMapper: (_ChartData data, _) => data.x,
                  yValueMapper: (_ChartData data, _) => data.y,
                  name: 'Sales',
                  color: ColorManager.primary,
                  markerSettings: const MarkerSettings(isVisible: true),
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  final String title;

  const _PlaceholderScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.construction_rounded,
            size: DimensionManager.iconExtraLarge * 1.5,
            color: ColorManager.grey,
          ),
          const SizedBox(height: SpacingManager.lg),
          Text(
            title,
            style: TypographyManager.getHeadlineMedium(
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: SpacingManager.sm),
          Text(
            'This module is ready for implementation.',
            style: TypographyManager.getBodyMedium(color: ColorManager.grey),
          ),
        ],
      ),
    );
  }
}

class _ChartData {
  final String x;
  final double y;

  _ChartData(this.x, this.y);
}
