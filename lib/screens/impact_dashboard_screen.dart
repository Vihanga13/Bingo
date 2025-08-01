import 'package:flutter/material.dart';
import 'dart:math' as math;

class ImpactDashboardScreen extends StatefulWidget {
  const ImpactDashboardScreen({super.key});

  @override
  State<ImpactDashboardScreen> createState() => _ImpactDashboardScreenState();
}

class _ImpactDashboardScreenState extends State<ImpactDashboardScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _chartController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _chartAnimation;

  // Impact statistics
  final double _totalWasteCollected = 245.7; // kg
  final double _co2Saved = 189.3; // kg
  final int _pickupsCompleted = 47;
  final double _recyclingRate = 87.5; // percentage
  final int _treesEquivalent = 12;
  final double _energySaved = 456.8; // kWh

  // Monthly data for charts
  final List<Map<String, dynamic>> _monthlyData = [
    {'month': 'Jan', 'waste': 18.5, 'co2': 14.2, 'pickups': 3},
    {'month': 'Feb', 'waste': 22.3, 'co2': 17.8, 'pickups': 4},
    {'month': 'Mar', 'waste': 31.7, 'co2': 24.1, 'pickups': 6},
    {'month': 'Apr', 'waste': 28.9, 'co2': 22.5, 'pickups': 5},
    {'month': 'May', 'waste': 35.2, 'co2': 27.9, 'pickups': 7},
    {'month': 'Jun', 'waste': 42.1, 'co2': 33.6, 'pickups': 8},
    {'month': 'Jul', 'waste': 38.4, 'co2': 30.1, 'pickups': 7},
    {'month': 'Aug', 'waste': 28.6, 'co2': 19.1, 'pickups': 7},
  ];

  // Waste category breakdown
  final List<Map<String, dynamic>> _wasteCategories = [
    {'name': 'Plastic', 'amount': 89.2, 'color': Colors.blue, 'percentage': 36.3},
    {'name': 'Paper', 'amount': 67.4, 'color': Colors.green, 'percentage': 27.4},
    {'name': 'Metal', 'amount': 45.8, 'color': Colors.orange, 'percentage': 18.6},
    {'name': 'Glass', 'amount': 32.1, 'color': Colors.purple, 'percentage': 13.1},
    {'name': 'Electronics', 'amount': 11.2, 'color': Colors.red, 'percentage': 4.6},
  ];

  // Global impact comparison
  final Map<String, dynamic> _globalStats = {
    'userRank': 147,
    'totalUsers': 5420,
    'globalWaste': 128450, // kg
    'globalCO2': 97320, // kg
    'averageUser': 52.3, // kg waste per user
  };

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _chartController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    
    _chartAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _chartController, curve: Curves.easeOutCubic),
    );
    
    _startAnimations();
  }

  void _startAnimations() async {
    _fadeController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _chartController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _chartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Impact Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF4CAF50),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: _shareImpact,
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: CustomScrollView(
          slivers: [
            // Hero Stats Section
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(16),
                child: _buildHeroStatsCard(),
              ),
            ),

            // Key Metrics Grid
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildKeyMetricsGrid(),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // Monthly Progress Chart
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildMonthlyProgressCard(),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // Waste Breakdown
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildWasteBreakdownCard(),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // Global Impact
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildGlobalImpactCard(),
              ),
            ),

            // Environmental Facts
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(16),
                child: _buildEnvironmentalFactsCard(),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroStatsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF4CAF50),
            const Color(0xFF66BB6A),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4CAF50).withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(
                Icons.eco,
                color: Colors.white,
                size: 28,
              ),
              SizedBox(width: 12),
              Text(
                'Your Environmental Impact',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildHeroStat(
                  '${_totalWasteCollected.toStringAsFixed(1)}kg',
                  'Waste Collected',
                  Icons.recycling,
                ),
              ),
              Container(
                width: 1,
                height: 60,
                color: Colors.white.withValues(alpha: 0.3),
              ),
              Expanded(
                child: _buildHeroStat(
                  '${_co2Saved.toStringAsFixed(1)}kg',
                  'CO₂ Saved',
                  Icons.cloud_off,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.park,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Equivalent to planting $_treesEquivalent trees',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroStat(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 24,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildKeyMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.3,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildMetricCard(
          'Pickups',
          _pickupsCompleted.toString(),
          Icons.local_shipping,
          Colors.blue,
          'Total collections',
        ),
        _buildMetricCard(
          'Recycling Rate',
          '${_recyclingRate.toStringAsFixed(1)}%',
          Icons.refresh,
          Colors.orange,
          'Successfully recycled',
        ),
        _buildMetricCard(
          'Energy Saved',
          '${_energySaved.toStringAsFixed(0)} kWh',
          Icons.flash_on,
          Colors.amber,
          'Equivalent energy',
        ),
        _buildMetricCard(
          'Days Active',
          '127',
          Icons.calendar_today,
          Colors.purple,
          'Since joining',
        ),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyProgressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.trending_up,
                color: Color(0xFF4CAF50),
                size: 24,
              ),
              SizedBox(width: 12),
              Text(
                'Monthly Progress',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          AnimatedBuilder(
            animation: _chartAnimation,
            builder: (context, child) {
              return SizedBox(
                height: 200,
                child: _buildBarChart(),
              );
            },
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildChartLegend('Waste (kg)', Colors.green),
              _buildChartLegend('CO₂ Saved (kg)', Colors.blue),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    final maxWaste = _monthlyData.map((e) => e['waste'] as double).reduce(math.max);
    final maxCO2 = _monthlyData.map((e) => e['co2'] as double).reduce(math.max);
    final maxValue = math.max(maxWaste, maxCO2);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: _monthlyData.asMap().entries.map((entry) {
        final data = entry.value;
        final wasteHeight = (data['waste'] / maxValue) * 160 * _chartAnimation.value;
        final co2Height = (data['co2'] / maxValue) * 160 * _chartAnimation.value;

        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: wasteHeight,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 2),
                    Expanded(
                      child: Container(
                        height: co2Height,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  data['month'],
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildChartLegend(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildWasteBreakdownCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.pie_chart,
                color: Color(0xFF4CAF50),
                size: 24,
              ),
              SizedBox(width: 12),
              Text(
                'Waste Breakdown',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: AnimatedBuilder(
                  animation: _chartAnimation,
                  builder: (context, child) {
                    return SizedBox(
                      height: 120,
                      child: _buildPieChart(),
                    );
                  },
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  children: _wasteCategories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: category['color'],
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              category['name'],
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                          Text(
                            '${category['amount'].toStringAsFixed(1)}kg',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPieChart() {
    return CustomPaint(
      size: const Size(120, 120),
      painter: PieChartPainter(
        categories: _wasteCategories,
        animationValue: _chartAnimation.value,
      ),
    );
  }

  Widget _buildGlobalImpactCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.public,
                color: Color(0xFF4CAF50),
                size: 24,
              ),
              SizedBox(width: 12),
              Text(
                'Global Impact',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade50, Colors.green.shade50],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Your Global Rank',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '#${_globalStats['userRank']} of ${_globalStats['totalUsers']}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4CAF50),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: 1.0 - ((_globalStats['userRank'] as int) / (_globalStats['totalUsers'] as int)),
                  backgroundColor: Colors.grey[200],
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildGlobalStat(
                  'Community Total',
                  '${(_globalStats['globalWaste'] / 1000).toStringAsFixed(1)}T',
                  'Waste Collected',
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: Colors.grey[200],
              ),
              Expanded(
                child: _buildGlobalStat(
                  'Your Contribution',
                  '${((_totalWasteCollected / _globalStats['globalWaste']) * 100).toStringAsFixed(2)}%',
                  'of Total Impact',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGlobalStat(String label, String value, String subtitle) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[500],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildEnvironmentalFactsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.teal.shade400,
            Colors.teal.shade600,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.teal.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                color: Colors.white,
                size: 24,
              ),
              SizedBox(width: 12),
              Text(
                'Did You Know?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Your waste collection efforts have prevented the equivalent of:',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          _buildEnvironmentalFact(
            Icons.directions_car,
            'Driving ${(_co2Saved * 4.5).toStringAsFixed(0)} km in a car',
          ),
          const SizedBox(height: 12),
          _buildEnvironmentalFact(
            Icons.water_drop,
            'Saving ${(_totalWasteCollected * 15).toStringAsFixed(0)} liters of water',
          ),
          const SizedBox(height: 12),
          _buildEnvironmentalFact(
            Icons.home,
            'Powering a home for ${(_energySaved / 30).toStringAsFixed(1)} days',
          ),
        ],
      ),
    );
  }

  Widget _buildEnvironmentalFact(IconData icon, String fact) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            fact,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  void _shareImpact() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Share Your Impact',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'I\'ve collected ${_totalWasteCollected.toStringAsFixed(1)}kg of waste and saved ${_co2Saved.toStringAsFixed(1)}kg of CO₂ with BinGo! 🌍♻️',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '#BinGo #SustainableLiving #RecyclingChampion',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Impact shared successfully! 🌟'),
                      backgroundColor: Color(0xFF4CAF50),
                    ),
                  );
                },
                icon: const Icon(Icons.share),
                label: const Text('Share to Social Media'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom painter for pie chart
class PieChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> categories;
  final double animationValue;

  PieChartPainter({
    required this.categories,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 10;
    
    double startAngle = -math.pi / 2;
    final total = categories.fold(0.0, (sum, item) => sum + (item['percentage'] as double));
    
    for (final category in categories) {
      final percentage = category['percentage'] as double;
      final sweepAngle = (percentage / total) * 2 * math.pi * animationValue;
      
      final paint = Paint()
        ..color = category['color']
        ..style = PaintingStyle.fill;
      
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        paint,
      );
      
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
