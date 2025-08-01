import 'package:flutter/material.dart';
import 'book_pickup_screen.dart';
import 'driver_tracking_screen.dart';

class PickupConfirmationScreen extends StatefulWidget {
  final Map<String, dynamic> bookingData;

  const PickupConfirmationScreen({
    super.key,
    required this.bookingData,
  });

  @override
  State<PickupConfirmationScreen> createState() => _PickupConfirmationScreenState();
}

class _PickupConfirmationScreenState extends State<PickupConfirmationScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _isConfirming = false;

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    _startAnimations();
  }

  void _startAnimations() async {
    _fadeController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  String _calculateFee() {
    final pickupType = widget.bookingData['pickupType'] as String?;
    final weight = widget.bookingData['weight'] as String?;
    
    if (pickupType == 'general') {
      return 'FREE';
    } else if (pickupType == 'weee') {
      return '£5.00';
    } else if (pickupType == 'package') {
      if (weight != null && weight.isNotEmpty) {
        final weightValue = double.tryParse(weight) ?? 0;
        if (weightValue > 10) {
          return '£8.00';
        }
      }
      return '£3.00';
    }
    return 'FREE';
  }

  Color _getFeeColor() {
    final fee = _calculateFee();
    return fee == 'FREE' ? Colors.green : Colors.orange;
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

  void _editBooking() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const BookPickupScreen(),
      ),
    );
  }

  void _confirmBooking() async {
    setState(() {
      _isConfirming = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Show success and navigate to tracking
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text('Pickup confirmed! Driver assigned.'),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );

    // Navigate to driver tracking
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => DriverTrackingScreen(
          bookingData: widget.bookingData,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pickupType = widget.bookingData['pickupType'] as String? ?? '';
    final address = widget.bookingData['address'] as String? ?? '';
    final date = widget.bookingData['date'] as DateTime?;
    final time = widget.bookingData['time'] as TimeOfDay?;
    final weight = widget.bookingData['weight'] as String?;
    final instructions = widget.bookingData['instructions'] as String?;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Confirm Pickup',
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
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                const Text(
                  'Review Your Booking',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Please review the details before confirming',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 30),

                // Booking Summary Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with icon
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: _getPickupTypeColor(pickupType).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              _getPickupTypeIcon(pickupType),
                              color: _getPickupTypeColor(pickupType),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _getPickupTypeTitle(pickupType),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Pickup Request',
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
                      
                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 16),

                      // Details
                      _buildDetailRow(Icons.location_on_outlined, 'Address', address),
                      const SizedBox(height: 16),
                      
                      _buildDetailRow(
                        Icons.calendar_today_outlined,
                        'Date',
                        date != null ? '${date.day}/${date.month}/${date.year}' : 'Not selected',
                      ),
                      const SizedBox(height: 16),
                      
                      _buildDetailRow(
                        Icons.access_time_outlined,
                        'Time',
                        time != null ? time.format(context) : 'Not selected',
                      ),
                      
                      if (weight != null && weight.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        _buildDetailRow(Icons.scale_outlined, 'Weight', '$weight kg'),
                      ],
                      
                      if (instructions != null && instructions.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        _buildDetailRow(Icons.note_outlined, 'Instructions', instructions),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Fee Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _getFeeColor().withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _getFeeColor().withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _calculateFee() == 'FREE' ? Icons.card_giftcard : Icons.payment,
                        color: _getFeeColor(),
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Estimated Fee',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              _calculateFee(),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: _getFeeColor(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_calculateFee() == 'FREE')
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'No Charge',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Action Buttons
                Column(
                  children: [
                    // Confirm Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isConfirming ? null : _confirmBooking,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        child: _isConfirming
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Text(
                                    'Confirming...',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.check_circle, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    'Confirm Pickup',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // Edit Button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _isConfirming ? null : _editBooking,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.deepPurple,
                          side: const BorderSide(color: Colors.deepPurple),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.edit, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Edit Details',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: Colors.deepPurple,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
