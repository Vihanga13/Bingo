import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'route_optimization_map_screen.dart';
import 'pickup_details_screen.dart';

class TodaysRouteScreen extends StatefulWidget {
  const TodaysRouteScreen({super.key});

  @override
  State<TodaysRouteScreen> createState() => _TodaysRouteScreenState();
}

class _TodaysRouteScreenState extends State<TodaysRouteScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  
  String selectedFilter = 'All';
  List<String> filters = ['All', 'Pending', 'In Progress', 'Completed'];

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  // Sample route data - in real app this would come from API
  List<RouteItem> get routeItems => [
    RouteItem(
      id: 'R001',
      customerName: 'Sarah Johnson',
      address: '123 Oak Street, Downtown',
      wasteType: 'Household Waste',
      estimatedDuration: '15 mins',
      earnings: 18.50,
      status: RouteStatus.pending,
      priority: Priority.normal,
      timeSlot: '9:00 AM - 9:30 AM',
      phoneNumber: '+1 234-567-8901',
      specialInstructions: 'Leave bins at the side gate',
      distance: '0.8 km',
    ),
    RouteItem(
      id: 'R002',
      customerName: 'Mike Chen',
      address: '456 Pine Avenue, Uptown',
      wasteType: 'Recyclables',
      estimatedDuration: '10 mins',
      earnings: 12.00,
      status: RouteStatus.inProgress,
      priority: Priority.high,
      timeSlot: '9:30 AM - 10:00 AM',
      phoneNumber: '+1 234-567-8902',
      specialInstructions: 'Ring doorbell on arrival',
      distance: '1.2 km',
    ),
    RouteItem(
      id: 'R003',
      customerName: 'Emma Davis',
      address: '789 Elm Street, Midtown',
      wasteType: 'Organic Waste',
      estimatedDuration: '12 mins',
      earnings: 15.75,
      status: RouteStatus.completed,
      priority: Priority.normal,
      timeSlot: '8:30 AM - 9:00 AM',
      phoneNumber: '+1 234-567-8903',
      specialInstructions: 'Bins are in the backyard',
      distance: '0.5 km',
    ),
    RouteItem(
      id: 'R004',
      customerName: 'James Wilson',
      address: '321 Maple Road, Westside',
      wasteType: 'Mixed Waste',
      estimatedDuration: '20 mins',
      earnings: 22.50,
      status: RouteStatus.pending,
      priority: Priority.urgent,
      timeSlot: '10:00 AM - 10:30 AM',
      phoneNumber: '+1 234-567-8904',
      specialInstructions: 'Large items included - bring extra bags',
      distance: '2.1 km',
    ),
    RouteItem(
      id: 'R005',
      customerName: 'Lisa Brown',
      address: '654 Cedar Lane, Eastside',
      wasteType: 'E-Waste',
      estimatedDuration: '18 mins',
      earnings: 28.00,
      status: RouteStatus.pending,
      priority: Priority.high,
      timeSlot: '10:30 AM - 11:00 AM',
      phoneNumber: '+1 234-567-8905',
      specialInstructions: 'Electronic items - handle with care',
      distance: '1.8 km',
    ),
    RouteItem(
      id: 'R006',
      customerName: 'David Garcia',
      address: '987 Birch Drive, Southend',
      wasteType: 'Garden Waste',
      estimatedDuration: '25 mins',
      earnings: 32.00,
      status: RouteStatus.inProgress,
      priority: Priority.normal,
      timeSlot: '11:00 AM - 11:30 AM',
      phoneNumber: '+1 234-567-8906',
      specialInstructions: 'Heavy bags - use equipment',
      distance: '3.2 km',
    ),
  ];

  List<RouteItem> get filteredItems {
    if (selectedFilter == 'All') return routeItems;
    
    RouteStatus? filterStatus;
    switch (selectedFilter) {
      case 'Pending':
        filterStatus = RouteStatus.pending;
        break;
      case 'In Progress':
        filterStatus = RouteStatus.inProgress;
        break;
      case 'Completed':
        filterStatus = RouteStatus.completed;
        break;
    }
    
    return routeItems.where((item) => item.status == filterStatus).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Today\'s Route',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFFFF9800),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.map, color: Colors.white),
            onPressed: () {
              // Open route optimization map
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RouteOptimizationMapScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              // Refresh route data
              HapticFeedback.lightImpact();
              setState(() {});
            },
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            // Route Summary Header
            _buildRouteSummaryHeader(),
            
            // Filter Tabs
            _buildFilterTabs(),
            
            // Route List
            Expanded(
              child: filteredItems.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: filteredItems.length,
                      itemBuilder: (context, index) {
                        return _buildRouteItemCard(filteredItems[index], index);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Start navigation for all pending routes
          _startNavigation();
        },
        backgroundColor: const Color(0xFFFF9800),
        icon: const Icon(Icons.navigation, color: Colors.white),
        label: const Text(
          'Start Navigation',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildRouteSummaryHeader() {
    final pendingCount = routeItems.where((item) => item.status == RouteStatus.pending).length;
    final inProgressCount = routeItems.where((item) => item.status == RouteStatus.inProgress).length;
    final completedCount = routeItems.where((item) => item.status == RouteStatus.completed).length;
    final totalEarnings = routeItems.fold<double>(0, (sum, item) => sum + item.earnings);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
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
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Today\'s Summary',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$${totalEarnings.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  icon: Icons.schedule,
                  label: 'Pending',
                  value: pendingCount.toString(),
                  color: Colors.orange[300]!,
                ),
              ),
              Expanded(
                child: _buildSummaryItem(
                  icon: Icons.play_circle,
                  label: 'In Progress',
                  value: inProgressCount.toString(),
                  color: Colors.blue[300]!,
                ),
              ),
              Expanded(
                child: _buildSummaryItem(
                  icon: Icons.check_circle,
                  label: 'Completed',
                  value: completedCount.toString(),
                  color: Colors.green[300]!,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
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
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = selectedFilter == filter;
          
          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(
                filter,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFFFF9800),
                  fontWeight: FontWeight.w600,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  selectedFilter = filter;
                });
                HapticFeedback.selectionClick();
              },
              selectedColor: const Color(0xFFFF9800),
              backgroundColor: Colors.white,
              side: const BorderSide(color: Color(0xFFFF9800)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRouteItemCard(RouteItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showRouteDetails(item),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _getStatusColor(item.status).withValues(alpha: 0.3),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _getStatusColor(item.status).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          color: _getStatusColor(item.status),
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
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.customerName,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                              _buildPriorityBadge(item.priority),
                            ],
                          ),
                          Text(
                            item.timeSlot,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildStatusBadge(item.status),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                // Address Row
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.grey[600], size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item.address,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.distance,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 8),
                
                // Waste Type & Duration Row
                Row(
                  children: [
                    Icon(Icons.delete_outline, color: Colors.grey[600], size: 16),
                    const SizedBox(width: 8),
                    Text(
                      item.wasteType,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.access_time, color: Colors.grey[600], size: 16),
                    const SizedBox(width: 4),
                    Text(
                      item.estimatedDuration,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                // Bottom Row - Earnings & Actions
                Row(
                  children: [
                    Text(
                      '\$${item.earnings.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const Spacer(),
                    if (item.status == RouteStatus.pending) ...[
                      OutlinedButton.icon(
                        onPressed: () => _startPickup(item),
                        icon: const Icon(Icons.play_arrow, size: 16),
                        label: const Text('Start'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFFF9800),
                          side: const BorderSide(color: Color(0xFFFF9800)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                    ] else if (item.status == RouteStatus.inProgress) ...[
                      ElevatedButton.icon(
                        onPressed: () => _completePickup(item),
                        icon: const Icon(Icons.check, size: 16),
                        label: const Text('Complete'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                    ] else ...[
                      Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 24,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(RouteStatus status) {
    Color color;
    String text;
    IconData icon;
    
    switch (status) {
      case RouteStatus.pending:
        color = Colors.orange;
        text = 'Pending';
        icon = Icons.schedule;
        break;
      case RouteStatus.inProgress:
        color = Colors.blue;
        text = 'In Progress';
        icon = Icons.play_circle;
        break;
      case RouteStatus.completed:
        color = Colors.green;
        text = 'Completed';
        icon = Icons.check_circle;
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriorityBadge(Priority priority) {
    if (priority == Priority.normal) return const SizedBox.shrink();
    
    Color color;
    String text;
    
    switch (priority) {
      case Priority.high:
        color = Colors.orange;
        text = 'HIGH';
        break;
      case Priority.urgent:
        color = Colors.red;
        text = 'URGENT';
        break;
      case Priority.normal:
        return const SizedBox.shrink();
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.route_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No routes found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No ${selectedFilter.toLowerCase()} routes for today',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(RouteStatus status) {
    switch (status) {
      case RouteStatus.pending:
        return Colors.orange;
      case RouteStatus.inProgress:
        return Colors.blue;
      case RouteStatus.completed:
        return Colors.green;
    }
  }

  void _showRouteDetails(RouteItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => RouteDetailsBottomSheet(item: item),
    );
  }

  void _startPickup(RouteItem item) {
    // Navigate to pickup details screen
    HapticFeedback.lightImpact();
    
    final pickupDetails = PickupDetails(
      id: item.id,
      customerName: item.customerName,
      phoneNumber: item.phoneNumber,
      address: item.address,
      wasteType: item.wasteType,
      timeSlot: item.timeSlot,
      earnings: item.earnings,
      estimatedDuration: int.tryParse(item.estimatedDuration.replaceAll(' min', '')) ?? 15,
      specialInstructions: item.specialInstructions,
    );
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PickupDetailsScreen(pickup: pickupDetails),
      ),
    );
  }

  void _completePickup(RouteItem item) {
    // Navigate to pickup details screen for completion
    HapticFeedback.lightImpact();
    
    final pickupDetails = PickupDetails(
      id: item.id,
      customerName: item.customerName,
      phoneNumber: item.phoneNumber,
      address: item.address,
      wasteType: item.wasteType,
      timeSlot: item.timeSlot,
      earnings: item.earnings,
      estimatedDuration: int.tryParse(item.estimatedDuration.replaceAll(' min', '')) ?? 15,
      specialInstructions: item.specialInstructions,
    );
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PickupDetailsScreen(pickup: pickupDetails),
      ),
    );
  }

  void _startNavigation() {
    final pendingRoutes = routeItems.where((item) => item.status == RouteStatus.pending).length;
    
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Starting navigation for $pendingRoutes pending routes'),
        backgroundColor: const Color(0xFFFF9800),
      ),
    );
  }
}

// Route Details Bottom Sheet
class RouteDetailsBottomSheet extends StatelessWidget {
  final RouteItem item;

  const RouteDetailsBottomSheet({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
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
                Expanded(
                  child: Text(
                    'Route Details',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          
          const Divider(),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Customer Info
                  _buildDetailSection(
                    'Customer Information',
                    [
                      _buildDetailRow(Icons.person, 'Name', item.customerName),
                      _buildDetailRow(Icons.phone, 'Phone', item.phoneNumber),
                      _buildDetailRow(Icons.location_on, 'Address', item.address),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Pickup Details
                  _buildDetailSection(
                    'Pickup Details',
                    [
                      _buildDetailRow(Icons.delete_outline, 'Waste Type', item.wasteType),
                      _buildDetailRow(Icons.schedule, 'Time Slot', item.timeSlot),
                      _buildDetailRow(Icons.timer, 'Est. Duration', item.estimatedDuration),
                      _buildDetailRow(Icons.attach_money, 'Earnings', '\$${item.earnings.toStringAsFixed(2)}'),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Special Instructions
                  if (item.specialInstructions.isNotEmpty) ...[
                    _buildDetailSection(
                      'Special Instructions',
                      [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item.specialInstructions,
                            style: const TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                  
                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Call customer
                          },
                          icon: const Icon(Icons.phone),
                          label: const Text('Call Customer'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Navigate to location
                          },
                          icon: const Icon(Icons.navigation),
                          label: const Text('Navigate'),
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

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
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

// Data Models
enum RouteStatus { pending, inProgress, completed }
enum Priority { normal, high, urgent }

class RouteItem {
  final String id;
  final String customerName;
  final String address;
  final String wasteType;
  final String estimatedDuration;
  final double earnings;
  final RouteStatus status;
  final Priority priority;
  final String timeSlot;
  final String phoneNumber;
  final String specialInstructions;
  final String distance;

  RouteItem({
    required this.id,
    required this.customerName,
    required this.address,
    required this.wasteType,
    required this.estimatedDuration,
    required this.earnings,
    required this.status,
    required this.priority,
    required this.timeSlot,
    required this.phoneNumber,
    required this.specialInstructions,
    required this.distance,
  });
}
