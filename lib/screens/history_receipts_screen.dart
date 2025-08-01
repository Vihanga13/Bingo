import 'package:flutter/material.dart';

class HistoryReceiptsScreen extends StatefulWidget {
  const HistoryReceiptsScreen({super.key});

  @override
  State<HistoryReceiptsScreen> createState() => _HistoryReceiptsScreenState();
}

class _HistoryReceiptsScreenState extends State<HistoryReceiptsScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  String _selectedFilter = 'All';
  String _selectedDateRange = 'All Time';
  
  final List<Map<String, dynamic>> _pickupHistory = [
    {
      'id': 'PU001',
      'date': DateTime.now().subtract(const Duration(days: 2)),
      'type': 'general',
      'status': 'completed',
      'weight': '8.5',
      'collector': 'Alex Johnson',
      'address': '123 Green Street, London',
      'fee': 'FREE',
      'receipt': 'RC001',
      'environmental_impact': '2.1 kg CO2 saved',
    },
    {
      'id': 'PU002',
      'date': DateTime.now().subtract(const Duration(days: 5)),
      'type': 'weee',
      'status': 'completed',
      'weight': '12.0',
      'collector': 'Sarah Mitchell',
      'address': '123 Green Street, London',
      'fee': '£5.00',
      'receipt': 'RC002',
      'environmental_impact': '15.8 kg CO2 saved',
    },
    {
      'id': 'PU003',
      'date': DateTime.now().subtract(const Duration(days: 8)),
      'type': 'package',
      'status': 'completed',
      'weight': '3.2',
      'collector': 'Mike Chen',
      'address': '123 Green Street, London',
      'fee': '£3.00',
      'receipt': 'RC003',
      'environmental_impact': '1.2 kg CO2 saved',
    },
    {
      'id': 'PU004',
      'date': DateTime.now().subtract(const Duration(days: 12)),
      'type': 'general',
      'status': 'completed',
      'weight': '15.7',
      'collector': 'Emma Davis',
      'address': '123 Green Street, London',
      'fee': 'FREE',
      'receipt': 'RC004',
      'environmental_impact': '4.2 kg CO2 saved',
    },
    {
      'id': 'PU005',
      'date': DateTime.now().subtract(const Duration(days: 18)),
      'type': 'weee',
      'status': 'completed',
      'weight': '7.8',
      'collector': 'James Wilson',
      'address': '123 Green Street, London',
      'fee': '£5.00',
      'receipt': 'RC005',
      'environmental_impact': '9.1 kg CO2 saved',
    },
    {
      'id': 'PU006',
      'date': DateTime.now().subtract(const Duration(days: 25)),
      'type': 'package',
      'status': 'completed',
      'weight': '18.5',
      'collector': 'Lisa Thompson',
      'address': '123 Green Street, London',
      'fee': '£8.00',
      'receipt': 'RC006',
      'environmental_impact': '6.8 kg CO2 saved',
    },
  ];

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredPickups {
    List<Map<String, dynamic>> filtered = List.from(_pickupHistory);
    
    // Filter by type
    if (_selectedFilter != 'All') {
      filtered = filtered.where((pickup) => 
        pickup['type'] == _selectedFilter.toLowerCase()).toList();
    }
    
    // Filter by date range
    final now = DateTime.now();
    if (_selectedDateRange != 'All Time') {
      switch (_selectedDateRange) {
        case 'Last 7 Days':
          filtered = filtered.where((pickup) => 
            now.difference(pickup['date']).inDays <= 7).toList();
          break;
        case 'Last 30 Days':
          filtered = filtered.where((pickup) => 
            now.difference(pickup['date']).inDays <= 30).toList();
          break;
        case 'Last 3 Months':
          filtered = filtered.where((pickup) => 
            now.difference(pickup['date']).inDays <= 90).toList();
          break;
      }
    }
    
    return filtered;
  }

  String _getPickupTypeTitle(String type) {
    switch (type) {
      case 'general':
        return 'General Books';
      case 'weee':
        return 'WEEE Items';
      case 'package':
        return 'Package Pickup';
      default:
        return 'Unknown';
    }
  }

  IconData _getPickupTypeIcon(String type) {
    switch (type) {
      case 'general':
        return Icons.menu_book;
      case 'weee':
        return Icons.electrical_services;
      case 'package':
        return Icons.inventory_2;
      default:
        return Icons.help_outline;
    }
  }

  Color _getPickupTypeColor(String type) {
    switch (type) {
      case 'general':
        return Colors.blue;
      case 'weee':
        return Colors.orange;
      case 'package':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;
    
    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference < 7) {
      return '$difference days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  void _showReceiptDetails(Map<String, dynamic> pickup) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildReceiptModal(pickup),
    );
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildFilterModal(),
    );
  }

  double _calculateTotalWeight() {
    return _filteredPickups.fold(0.0, (sum, pickup) => 
      sum + double.parse(pickup['weight']));
  }

  double _calculateTotalCO2Saved() {
    return _filteredPickups.fold(0.0, (sum, pickup) {
      final impact = pickup['environmental_impact'] as String;
      final value = double.tryParse(impact.split(' ')[0]) ?? 0.0;
      return sum + value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredPickups = _filteredPickups;
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'History & Receipts',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterOptions,
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: CustomScrollView(
          slivers: [
            // Summary Stats
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.deepPurple,
                      Colors.deepPurple[400]!,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Your Environmental Impact',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '${filteredPickups.length}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Pickups',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: Colors.white30,
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '${_calculateTotalWeight().toStringAsFixed(1)}kg',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Collected',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: Colors.white30,
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '${_calculateTotalCO2Saved().toStringAsFixed(1)}kg',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'CO₂ Saved',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Filter Chips
            SliverToBoxAdapter(
              child: Container(
                height: 60,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildFilterChip('All', _selectedFilter),
                            _buildFilterChip('General', _selectedFilter),
                            _buildFilterChip('WEEE', _selectedFilter),
                            _buildFilterChip('Package', _selectedFilter),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.date_range, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            _selectedDateRange,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Pickup History List
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final pickup = filteredPickups[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                    child: _buildPickupCard(pickup),
                  );
                },
                childCount: filteredPickups.length,
              ),
            ),

            // Empty State
            if (filteredPickups.isEmpty)
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(40),
                  child: Column(
                    children: [
                      Icon(
                        Icons.history_outlined,
                        size: 80,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No pickups found',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Try adjusting your filters or schedule a new pickup',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String selected) {
    final isSelected = selected == label;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.deepPurple,
            fontWeight: FontWeight.w600,
          ),
        ),
        selected: isSelected,
        onSelected: (bool value) {
          setState(() {
            _selectedFilter = label;
          });
        },
        selectedColor: Colors.deepPurple,
        backgroundColor: Colors.white,
        side: BorderSide(
          color: isSelected ? Colors.deepPurple : Colors.grey[300]!,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _buildPickupCard(Map<String, dynamic> pickup) {
    return Container(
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showReceiptDetails(pickup),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _getPickupTypeColor(pickup['type']).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getPickupTypeIcon(pickup['type']),
                        color: _getPickupTypeColor(pickup['type']),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                _getPickupTypeTitle(pickup['type']),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'Completed',
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatDate(pickup['date']),
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    _buildDetailChip(
                      Icons.scale,
                      '${pickup['weight']} kg',
                      Colors.blue,
                    ),
                    const SizedBox(width: 8),
                    _buildDetailChip(
                      Icons.person,
                      pickup['collector'],
                      Colors.green,
                    ),
                    const Spacer(),
                    Text(
                      pickup['fee'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: pickup['fee'] == 'FREE' ? Colors.green : Colors.orange,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                Row(
                  children: [
                    Icon(
                      Icons.eco,
                      size: 16,
                      color: Colors.green[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      pickup['environmental_impact'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Tap for receipt',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.receipt_outlined,
                      size: 16,
                      color: Colors.grey[500],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailChip(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReceiptModal(Map<String, dynamic> pickup) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Receipt Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.receipt,
                      color: Colors.deepPurple,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Digital Receipt',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Receipt #${pickup['receipt']}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // Share receipt functionality
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Receipt shared successfully'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    icon: const Icon(Icons.share),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),
              
              // Receipt Details
              _buildReceiptRow('Pickup ID', pickup['id']),
              _buildReceiptRow('Date & Time', 
                '${pickup['date'].day}/${pickup['date'].month}/${pickup['date'].year} at 14:30'),
              _buildReceiptRow('Type', _getPickupTypeTitle(pickup['type'])),
              _buildReceiptRow('Weight', '${pickup['weight']} kg'),
              _buildReceiptRow('Collector', pickup['collector']),
              _buildReceiptRow('Address', pickup['address']),
              _buildReceiptRow('Status', 'Completed'),
              
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              
              // Fee Information
              Row(
                children: [
                  const Text(
                    'Fee',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    pickup['fee'],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: pickup['fee'] == 'FREE' ? Colors.green : Colors.orange,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Environmental Impact
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.green.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.eco,
                      color: Colors.green,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Environmental Impact',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
                          ),
                          Text(
                            pickup['environmental_impact'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Receipt downloaded'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      icon: const Icon(Icons.download),
                      label: const Text('Download'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                      label: const Text('Close'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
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
    );
  }

  Widget _buildReceiptRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterModal() {
    return Container(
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
            const Text(
              'Filter Options',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Date Range',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            
            Wrap(
              spacing: 8,
              children: [
                'All Time',
                'Last 7 Days',
                'Last 30 Days',
                'Last 3 Months',
              ].map((range) => _buildDateRangeChip(range)).toList(),
            ),
            
            const SizedBox(height: 24),
            
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _selectedFilter = 'All';
                        _selectedDateRange = 'All Time';
                      });
                      Navigator.pop(context);
                    },
                    child: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateRangeChip(String range) {
    final isSelected = _selectedDateRange == range;
    return FilterChip(
      label: Text(
        range,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.deepPurple,
          fontWeight: FontWeight.w600,
        ),
      ),
      selected: isSelected,
      onSelected: (bool value) {
        setState(() {
          _selectedDateRange = range;
        });
      },
      selectedColor: Colors.deepPurple,
      backgroundColor: Colors.white,
      side: BorderSide(
        color: isSelected ? Colors.deepPurple : Colors.grey[300]!,
      ),
    );
  }
}
