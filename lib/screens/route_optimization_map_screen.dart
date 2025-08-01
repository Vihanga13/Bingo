import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pickup_details_screen.dart';

class RouteOptimizationMapScreen extends StatefulWidget {
  const RouteOptimizationMapScreen({super.key});

  @override
  State<RouteOptimizationMapScreen> createState() => _RouteOptimizationMapScreenState();
}

class _RouteOptimizationMapScreenState extends State<RouteOptimizationMapScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _pulseAnimation;
  
  bool isNavigating = false;
  bool showOptimizationPanel = false;
  int currentStopIndex = 0;
  String selectedMapType = 'Standard';
  List<String> mapTypes = ['Standard', 'Satellite', 'Hybrid', 'Traffic'];

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    
    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    
    _fadeController.forward();
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  // Sample route data - optimized order
  List<RouteStop> get optimizedRoute => [
    RouteStop(
      id: 'R003',
      customerName: 'Emma Davis',
      address: '789 Elm Street, Midtown',
      latitude: 40.7589,
      longitude: -73.9851,
      wasteType: 'Organic Waste',
      estimatedDuration: 12,
      earnings: 15.75,
      status: RouteStopStatus.completed,
      priority: Priority.normal,
      timeSlot: '8:30 AM - 9:00 AM',
      order: 1,
      distance: 0.5,
    ),
    RouteStop(
      id: 'R001',
      customerName: 'Sarah Johnson',
      address: '123 Oak Street, Downtown',
      latitude: 40.7614,
      longitude: -73.9776,
      wasteType: 'Household Waste',
      estimatedDuration: 15,
      earnings: 18.50,
      status: RouteStopStatus.current,
      priority: Priority.normal,
      timeSlot: '9:00 AM - 9:30 AM',
      order: 2,
      distance: 0.8,
    ),
    RouteStop(
      id: 'R002',
      customerName: 'Mike Chen',
      address: '456 Pine Avenue, Uptown',
      latitude: 40.7505,
      longitude: -73.9934,
      wasteType: 'Recyclables',
      estimatedDuration: 10,
      earnings: 12.00,
      status: RouteStopStatus.pending,
      priority: Priority.high,
      timeSlot: '9:30 AM - 10:00 AM',
      order: 3,
      distance: 1.2,
    ),
    RouteStop(
      id: 'R004',
      customerName: 'James Wilson',
      address: '321 Maple Road, Westside',
      latitude: 40.7282,
      longitude: -73.9942,
      wasteType: 'Mixed Waste',
      estimatedDuration: 20,
      earnings: 22.50,
      status: RouteStopStatus.pending,
      priority: Priority.urgent,
      timeSlot: '10:00 AM - 10:30 AM',
      order: 4,
      distance: 2.1,
    ),
    RouteStop(
      id: 'R005',
      customerName: 'Lisa Brown',
      address: '654 Cedar Lane, Eastside',
      latitude: 40.7505,
      longitude: -73.9442,
      wasteType: 'E-Waste',
      estimatedDuration: 18,
      earnings: 28.00,
      status: RouteStopStatus.pending,
      priority: Priority.high,
      timeSlot: '10:30 AM - 11:00 AM',
      order: 5,
      distance: 1.8,
    ),
    RouteStop(
      id: 'R006',
      customerName: 'David Garcia',
      address: '987 Birch Drive, Southend',
      latitude: 40.7061,
      longitude: -73.9969,
      wasteType: 'Garden Waste',
      estimatedDuration: 25,
      earnings: 32.00,
      status: RouteStopStatus.pending,
      priority: Priority.normal,
      timeSlot: '11:00 AM - 11:30 AM',
      order: 6,
      distance: 3.2,
    ),
  ];

  RouteStop get currentStop => optimizedRoute[currentStopIndex];
  double get totalDistance => optimizedRoute.fold(0, (sum, stop) => sum + stop.distance);
  int get totalDuration => optimizedRoute.fold(0, (sum, stop) => sum + stop.estimatedDuration);
  double get totalEarnings => optimizedRoute.fold(0, (sum, stop) => sum + stop.earnings);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Stack(
          children: [
            // Map Container (Simulated)
            _buildMapContainer(),
            
            // Top Controls
            _buildTopControls(),
            
            // Route Optimization Panel
            if (showOptimizationPanel) _buildOptimizationPanel(),
            
            // Current Stop Info Card
            if (!showOptimizationPanel) _buildCurrentStopCard(),
            
            // Navigation Controls
            if (isNavigating && !showOptimizationPanel) _buildNavigationControls(),
            
            // Bottom Route Summary
            if (!showOptimizationPanel) _buildBottomRouteSummary(),
          ],
        ),
      ),
    );
  }

  Widget _buildMapContainer() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.blue[100]!,
            Colors.green[100]!,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Simulated Map with Route Points
          ...optimizedRoute.asMap().entries.map((entry) {
            final index = entry.key;
            final stop = entry.value;
            return _buildMapMarker(stop, index);
          }).toList(),
          
          // Route Lines (Simulated)
          CustomPaint(
            painter: RouteLinePainter(optimizedRoute, currentStopIndex),
            size: Size.infinite,
          ),
          
          // Map Type Overlay
          Positioned(
            top: 120,
            right: 16,
            child: _buildMapTypeSelector(),
          ),
        ],
      ),
    );
  }

  Widget _buildMapMarker(RouteStop stop, int index) {
    final isCompleted = stop.status == RouteStopStatus.completed;
    final isCurrent = stop.status == RouteStopStatus.current;
    
    // Calculate position based on lat/lng (simplified for demo)
    final left = (stop.longitude + 74) * MediaQuery.of(context).size.width * 8;
    final top = (40.8 - stop.latitude) * MediaQuery.of(context).size.height * 10;
    
    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onTap: () => _showStopDetails(stop),
        child: AnimatedBuilder(
          animation: isCurrent ? _pulseAnimation : 
                    const AlwaysStoppedAnimation(1.0),
          builder: (context, child) {
            return Transform.scale(
              scale: isCurrent ? _pulseAnimation.value : 1.0,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isCompleted ? Colors.green :
                         isCurrent ? Colors.orange :
                         Colors.blue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTopControls() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 10,
          left: 16,
          right: 16,
          bottom: 10,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withValues(alpha: 0.7),
              Colors.transparent,
            ],
          ),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              style: IconButton.styleFrom(
                backgroundColor: Colors.black.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Route Optimization',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${optimizedRoute.length} stops • ${totalDistance.toStringAsFixed(1)} km',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => setState(() => showOptimizationPanel = !showOptimizationPanel),
              icon: Icon(
                showOptimizationPanel ? Icons.map : Icons.list,
                color: Colors.white,
              ),
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFFFF9800),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: _optimizeRoute,
              icon: const Icon(Icons.route, color: Colors.white),
              style: IconButton.styleFrom(
                backgroundColor: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapTypeSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: mapTypes.map((type) {
          final isSelected = selectedMapType == type;
          return GestureDetector(
            onTap: () => setState(() => selectedMapType = type),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFF9800) : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                type,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOptimizationPanel() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Route Optimization',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: _reoptimizeRoute,
                    icon: const Icon(Icons.auto_fix_high, size: 16),
                    label: const Text('Re-optimize'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                  ),
                ],
              ),
            ),
            
            // Optimization Stats
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF9800), Color(0xFFFFA726)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildOptimizationStat(
                      icon: Icons.route,
                      value: '${totalDistance.toStringAsFixed(1)} km',
                      label: 'Total Distance',
                    ),
                  ),
                  Expanded(
                    child: _buildOptimizationStat(
                      icon: Icons.timer,
                      value: '${(totalDuration / 60).toStringAsFixed(1)}h',
                      label: 'Est. Time',
                    ),
                  ),
                  Expanded(
                    child: _buildOptimizationStat(
                      icon: Icons.savings,
                      value: '${(totalDistance * 0.15).toStringAsFixed(1)}L',
                      label: 'Fuel Saved',
                    ),
                  ),
                ],
              ),
            ),
            
            // Route List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: optimizedRoute.length,
                itemBuilder: (context, index) {
                  return _buildOptimizedStopCard(optimizedRoute[index], index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptimizationStat({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 11,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildOptimizedStopCard(RouteStop stop, int index) {
    final isCompleted = stop.status == RouteStopStatus.completed;
    final isCurrent = stop.status == RouteStopStatus.current;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showStopOptions(stop),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isCompleted ? Colors.green.withValues(alpha: 0.1) :
                     isCurrent ? Colors.orange.withValues(alpha: 0.1) :
                     Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isCompleted ? Colors.green :
                       isCurrent ? Colors.orange :
                       Colors.grey[300]!,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isCompleted ? Colors.green :
                           isCurrent ? Colors.orange :
                           Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              stop.customerName,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (stop.priority != Priority.normal)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: stop.priority == Priority.urgent ? Colors.red : Colors.orange,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                stop.priority == Priority.urgent ? 'URGENT' : 'HIGH',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      Text(
                        stop.address,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${stop.earnings.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      '${stop.distance} km',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                PopupMenuButton<String>(
                  onSelected: (value) => _handleStopAction(stop, value),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'skip',
                      child: Row(
                        children: [
                          Icon(Icons.skip_next, size: 16),
                          SizedBox(width: 8),
                          Text('Skip'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'reassign',
                      child: Row(
                        children: [
                          Icon(Icons.swap_horiz, size: 16),
                          SizedBox(width: 8),
                          Text('Reassign'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'navigate',
                      child: Row(
                        children: [
                          Icon(Icons.navigation, size: 16),
                          SizedBox(width: 8),
                          Text('Navigate'),
                        ],
                      ),
                    ),
                  ],
                  child: const Icon(Icons.more_vert, size: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStopCard() {
    return Positioned(
      top: 120,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${currentStopIndex + 1}',
                    style: const TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentStop.customerName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        currentStop.address,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text(
                      '\$${currentStop.earnings.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      '${currentStop.estimatedDuration} min',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _callCustomer(currentStop),
                    icon: const Icon(Icons.phone, size: 16),
                    label: const Text('Call'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      side: const BorderSide(color: Colors.blue),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _startNavigation(),
                    icon: const Icon(Icons.navigation, size: 16),
                    label: const Text('Navigate'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF9800),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationControls() {
    return Positioned(
      bottom: 120,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.navigation, color: Colors.green),
                const SizedBox(width: 8),
                const Text(
                  'Navigation Active',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const Spacer(),
                Text(
                  '0.3 km • 2 min',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _stopNavigation(),
                    child: const Text('Stop'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _completeStop(),
                    child: const Text('Arrived'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomRouteSummary() {
    final pendingStops = optimizedRoute.where((stop) => stop.status == RouteStopStatus.pending).length;
    
    return Positioned(
      bottom: 16,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFF9800), Color(0xFFFFA726)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$pendingStops stops remaining',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Est. ${(totalDuration / 60).toStringAsFixed(1)}h • \$${totalEarnings.toStringAsFixed(0)}',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton.icon(
              onPressed: () => _startRouteNavigation(),
              icon: const Icon(Icons.directions, size: 16),
              label: const Text('Start Route'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFFFF9800),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _optimizeRoute() {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Route optimized! Saved 2.3 km and 15 minutes'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _reoptimizeRoute() {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Re-optimizing route based on current traffic...'),
        backgroundColor: Color(0xFFFF9800),
      ),
    );
  }

  void _showStopDetails(RouteStop stop) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StopDetailsBottomSheet(stop: stop),
    );
  }

  void _showStopOptions(RouteStop stop) {
    showModalBottomSheet(
      context: context,
      builder: (context) => StopOptionsBottomSheet(
        stop: stop,
        onAction: (action) => _handleStopAction(stop, action),
      ),
    );
  }

  void _handleStopAction(RouteStop stop, String action) {
    switch (action) {
      case 'skip':
        _skipStop(stop);
        break;
      case 'reassign':
        _reassignStop(stop);
        break;
      case 'navigate':
        _navigateToStop(stop);
        break;
    }
  }

  void _skipStop(RouteStop stop) {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Skipped pickup for ${stop.customerName}'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _reassignStop(RouteStop stop) {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reassigning ${stop.customerName} to another driver'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _navigateToStop(RouteStop stop) {
    HapticFeedback.lightImpact();
    setState(() {
      isNavigating = true;
      currentStopIndex = optimizedRoute.indexOf(stop);
    });
  }

  void _callCustomer(RouteStop stop) {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Calling ${stop.customerName}...'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _startNavigation() {
    HapticFeedback.lightImpact();
    setState(() {
      isNavigating = true;
    });
  }

  void _stopNavigation() {
    HapticFeedback.lightImpact();
    setState(() {
      isNavigating = false;
    });
  }

  void _completeStop() {
    HapticFeedback.lightImpact();
    setState(() {
      isNavigating = false;
      if (currentStopIndex < optimizedRoute.length - 1) {
        currentStopIndex++;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pickup completed! Moving to next stop.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _startRouteNavigation() {
    HapticFeedback.lightImpact();
    setState(() {
      isNavigating = true;
      showOptimizationPanel = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Starting navigation for optimized route'),
        backgroundColor: Color(0xFFFF9800),
      ),
    );
  }
}

// Custom Painter for Route Lines
class RouteLinePainter extends CustomPainter {
  final List<RouteStop> stops;
  final int currentStopIndex;

  RouteLinePainter(this.stops, this.currentStopIndex);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withValues(alpha: 0.6)
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < stops.length - 1; i++) {
      final start = _getPointFromLatLng(stops[i], size);
      final end = _getPointFromLatLng(stops[i + 1], size);
      
      // Change color for completed segments
      if (i < currentStopIndex) {
        paint.color = Colors.green.withValues(alpha: 0.8);
      } else if (i == currentStopIndex) {
        paint.color = Colors.orange.withValues(alpha: 0.8);
      } else {
        paint.color = Colors.blue.withValues(alpha: 0.6);
      }
      
      canvas.drawLine(start, end, paint);
    }
  }

  Offset _getPointFromLatLng(RouteStop stop, Size size) {
    final x = (stop.longitude + 74) * size.width * 8;
    final y = (40.8 - stop.latitude) * size.height * 10;
    return Offset(x, y);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Bottom Sheet Widgets
class StopDetailsBottomSheet extends StatelessWidget {
  final RouteStop stop;

  const StopDetailsBottomSheet({super.key, required this.stop});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stop.customerName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailRow(Icons.location_on, 'Address', stop.address),
                  _buildDetailRow(Icons.delete_outline, 'Waste Type', stop.wasteType),
                  _buildDetailRow(Icons.schedule, 'Time Slot', stop.timeSlot),
                  _buildDetailRow(Icons.timer, 'Duration', '${stop.estimatedDuration} minutes'),
                  _buildDetailRow(Icons.attach_money, 'Earnings', '\$${stop.earnings.toStringAsFixed(2)}'),
                  _buildDetailRow(Icons.route, 'Distance', '${stop.distance} km'),
                  
                  const Spacer(),
                  
                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.close),
                          label: const Text('Close'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            _startPickupFromMap(context, stop);
                          },
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Start Pickup'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF9800),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _startPickupFromMap(BuildContext context, RouteStop stop) {
    final pickupDetails = PickupDetails(
      id: stop.id,
      customerName: stop.customerName,
      phoneNumber: '+1 (555) 123-4567', // Default phone number
      address: stop.address,
      wasteType: stop.wasteType,
      timeSlot: stop.timeSlot,
      earnings: stop.earnings,
      estimatedDuration: stop.estimatedDuration,
      specialInstructions: 'Please handle with care', // Default instructions
    );
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PickupDetailsScreen(pickup: pickupDetails),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StopOptionsBottomSheet extends StatelessWidget {
  final RouteStop stop;
  final Function(String) onAction;

  const StopOptionsBottomSheet({
    super.key,
    required this.stop,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Text(
            stop.customerName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _buildOptionButton(
            icon: Icons.navigation,
            title: 'Navigate to Location',
            subtitle: 'Start GPS navigation',
            color: Colors.green,
            onTap: () {
              Navigator.pop(context);
              onAction('navigate');
            },
          ),
          _buildOptionButton(
            icon: Icons.skip_next,
            title: 'Skip This Stop',
            subtitle: 'Skip and move to next',
            color: Colors.orange,
            onTap: () {
              Navigator.pop(context);
              onAction('skip');
            },
          ),
          _buildOptionButton(
            icon: Icons.swap_horiz,
            title: 'Reassign Stop',
            subtitle: 'Assign to another driver',
            color: Colors.blue,
            onTap: () {
              Navigator.pop(context);
              onAction('reassign');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: color, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// Data Models
enum RouteStopStatus { pending, current, completed }
enum Priority { normal, high, urgent }

class RouteStop {
  final String id;
  final String customerName;
  final String address;
  final double latitude;
  final double longitude;
  final String wasteType;
  final int estimatedDuration;
  final double earnings;
  final RouteStopStatus status;
  final Priority priority;
  final String timeSlot;
  final int order;
  final double distance;

  RouteStop({
    required this.id,
    required this.customerName,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.wasteType,
    required this.estimatedDuration,
    required this.earnings,
    required this.status,
    required this.priority,
    required this.timeSlot,
    required this.order,
    required this.distance,
  });
}
