import 'package:flutter/material.dart';

class HelpFaqScreen extends StatefulWidget {
  const HelpFaqScreen({super.key});

  @override
  State<HelpFaqScreen> createState() => _HelpFaqScreenState();
}

class _HelpFaqScreenState extends State<HelpFaqScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _selectedCategoryIndex = 0;

  final List<String> _categories = [
    'All',
    'Booking',
    'Payments',
    'Rewards',
    'Technical',
    'Account',
  ];

  final List<FaqItem> _faqItems = [
    // Booking Questions
    FaqItem(
      question: 'How do I schedule a pickup?',
      answer: 'To schedule a pickup:\n1. Tap "Book Pickup" on the home screen\n2. Select your waste type and weight\n3. Choose a convenient time slot\n4. Add your address details\n5. Confirm your booking\n\nYou\'ll receive a confirmation with pickup details.',
      category: 'Booking',
      keywords: ['schedule', 'book', 'pickup', 'appointment'],
    ),
    FaqItem(
      question: 'Can I cancel or reschedule my pickup?',
      answer: 'Yes! You can cancel or reschedule up to 2 hours before your scheduled time:\n\n• Go to "History" > "Upcoming Pickups"\n• Select your booking\n• Choose "Reschedule" or "Cancel"\n• Select a new time slot if rescheduling\n\nCancellations made less than 2 hours before may incur a small fee.',
      category: 'Booking',
      keywords: ['cancel', 'reschedule', 'change', 'modify'],
    ),
    FaqItem(
      question: 'What types of waste do you collect?',
      answer: 'We collect various types of recyclable waste:\n\n✅ Paper & Cardboard\n✅ Plastic bottles & containers\n✅ Metal cans & foil\n✅ Glass bottles & jars\n✅ Electronics (phones, laptops, etc.)\n\n❌ We don\'t collect:\n• Hazardous materials\n• Food waste\n• Medical waste\n• Broken glass',
      category: 'Booking',
      keywords: ['waste', 'types', 'recyclable', 'materials', 'collect'],
    ),

    // Payments Questions
    FaqItem(
      question: 'How much does pickup cost?',
      answer: 'Our pricing is transparent and fair:\n\n📦 Small pickup (0-10kg): £5\n📦 Medium pickup (11-25kg): £12\n📦 Large pickup (26-50kg): £20\n📦 Extra large (50kg+): £35\n\nPremium members get 20% off all services!\n\nYou can see the exact cost before confirming your booking.',
      category: 'Payments',
      keywords: ['cost', 'price', 'pricing', 'fee', 'charge'],
    ),
    FaqItem(
      question: 'What payment methods do you accept?',
      answer: 'We accept all major payment methods:\n\n💳 Credit/Debit Cards (Visa, Mastercard, Amex)\n📱 Digital Wallets (Apple Pay, Google Pay)\n🏦 Bank Transfer\n💰 Points from your Rewards Wallet\n\nAll payments are secure and encrypted. You can update your payment method in Settings.',
      category: 'Payments',
      keywords: ['payment', 'methods', 'cards', 'pay', 'billing'],
    ),
    FaqItem(
      question: 'Why was I charged a cancellation fee?',
      answer: 'Cancellation fees apply when:\n\n• Cancelling less than 2 hours before pickup: £2\n• No-show (not available during pickup window): £5\n• Repeated late cancellations: £3\n\nThis helps us manage driver schedules efficiently. To avoid fees, please cancel at least 2 hours in advance through the app.',
      category: 'Payments',
      keywords: ['cancellation', 'fee', 'charge', 'penalty'],
    ),

    // Rewards Questions
    FaqItem(
      question: 'How do I earn points?',
      answer: 'Earn points for every eco-friendly action:\n\n🌟 Complete a pickup: 50-200 points (based on weight)\n🎯 Achieve weekly goals: 100-500 points\n🏆 Unlock achievements: 50-1000 points\n📱 Refer friends: 250 points each\n📝 Leave reviews: 25 points\n🌱 Social sharing: 10 points\n\nMore weight = more points!',
      category: 'Rewards',
      keywords: ['points', 'earn', 'rewards', 'achievements'],
    ),
    FaqItem(
      question: 'How do I redeem my points?',
      answer: 'Redeem points in the Rewards Wallet:\n\n1. Go to "Rewards" from the home screen\n2. Browse available rewards\n3. Tap on any reward you can afford\n4. Confirm redemption\n\nReward options include:\n• Service discounts\n• Charity donations\n• Priority pickup\n• Eco-friendly products\n• Premium features',
      category: 'Rewards',
      keywords: ['redeem', 'rewards', 'spend', 'points', 'wallet'],
    ),
    FaqItem(
      question: 'Do my points expire?',
      answer: 'Points never expire as long as you remain active!\n\n✅ Your points are safe if you:\n• Complete at least 1 pickup every 12 months\n• Or log into the app every 6 months\n\n⚠️ Inactive accounts (no activity for 12+ months) may have points expire after a 30-day notice period.\n\nWe\'ll always notify you before any expiration.',
      category: 'Rewards',
      keywords: ['expire', 'points', 'validity', 'lifetime'],
    ),

    // Technical Questions
    FaqItem(
      question: 'The app is running slowly, what should I do?',
      answer: 'Try these troubleshooting steps:\n\n1. 📱 Close and restart the app\n2. 🔄 Check for app updates in your app store\n3. 📶 Ensure strong internet connection\n4. 🧹 Clear app cache in device settings\n5. 📲 Restart your device\n6. 💾 Free up device storage (need 1GB+)\n\nIf issues persist, contact our support team with your device model and app version.',
      category: 'Technical',
      keywords: ['slow', 'laggy', 'performance', 'crash', 'bug'],
    ),
    FaqItem(
      question: 'I can\'t track my driver, what\'s wrong?',
      answer: 'Driver tracking issues are usually due to:\n\n📍 Location permissions not granted\n📶 Weak GPS or internet signal\n🚛 Driver hasn\'t started route yet\n⏰ Pickup is more than 1 hour away\n\nTo fix:\n1. Enable location permissions for BinGo\n2. Ensure GPS is turned on\n3. Check if pickup time has arrived\n4. Refresh the tracking screen\n\nTracking becomes available 30 minutes before your pickup window.',
      category: 'Technical',
      keywords: ['tracking', 'location', 'gps', 'driver', 'map'],
    ),
    FaqItem(
      question: 'How do I update my notification preferences?',
      answer: 'Customize your notifications:\n\n1. Go to Settings (Profile icon)\n2. Tap "Notifications"\n3. Toggle on/off:\n   • Pickup reminders\n   • Driver updates\n   • Rewards notifications\n   • Weekly summaries\n   • Community updates\n\nYou can also set quiet hours and notification sounds. All changes take effect immediately.',
      category: 'Technical',
      keywords: ['notifications', 'settings', 'alerts', 'reminders'],
    ),

    // Account Questions
    FaqItem(
      question: 'How do I update my profile information?',
      answer: 'Update your profile easily:\n\n1. Tap the profile icon (top right)\n2. Select "Edit Profile"\n3. Update:\n   • Name and contact details\n   • Default pickup address\n   • Emergency contacts\n   • Communication preferences\n4. Save changes\n\nChanges are synced across all your devices instantly.',
      category: 'Account',
      keywords: ['profile', 'account', 'update', 'information', 'details'],
    ),
    FaqItem(
      question: 'How do I delete my account?',
      answer: 'We\'re sad to see you go! To delete your account:\n\n1. Go to Settings > Account\n2. Scroll to "Delete Account"\n3. Enter your password for confirmation\n4. Select a reason (helps us improve)\n5. Confirm deletion\n\n⚠️ This action is permanent and will:\n• Delete all your data\n• Cancel active bookings\n• Forfeit unused points\n\nConsider deactivating instead if you might return.',
      category: 'Account',
      keywords: ['delete', 'remove', 'account', 'deactivate'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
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
    _searchController.dispose();
    super.dispose();
  }

  List<FaqItem> get _filteredFaqs {
    List<FaqItem> filtered = _faqItems;
    
    // Filter by category
    if (_selectedCategoryIndex > 0) {
      final selectedCategory = _categories[_selectedCategoryIndex];
      filtered = filtered.where((item) => item.category == selectedCategory).toList();
    }
    
    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((item) {
        final query = _searchQuery.toLowerCase();
        return item.question.toLowerCase().contains(query) ||
               item.answer.toLowerCase().contains(query) ||
               item.keywords.any((keyword) => keyword.toLowerCase().contains(query));
      }).toList();
    }
    
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Help & FAQ',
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
            icon: const Icon(Icons.support_agent, color: Colors.white),
            onPressed: _showContactSupport,
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            // Search Section
            Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFF4CAF50),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                      decoration: const InputDecoration(
                        hintText: 'Search FAQ...',
                        prefixIcon: Icon(Icons.search, color: Color(0xFF4CAF50)),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Category Filter
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        final isSelected = _selectedCategoryIndex == index;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(
                              _categories[index],
                              style: TextStyle(
                                color: isSelected ? Colors.white : const Color(0xFF4CAF50),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategoryIndex = index;
                              });
                            },
                            backgroundColor: Colors.white,
                            selectedColor: const Color(0xFF4CAF50),
                            checkmarkColor: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Quick Support Section
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade50, Colors.green.shade50],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(Icons.help_outline, color: Color(0xFF4CAF50)),
                      SizedBox(width: 8),
                      Text(
                        'Need immediate help?',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildQuickSupportButton(
                          'Live Chat',
                          Icons.chat_bubble_outline,
                          Colors.blue,
                          _startLiveChat,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickSupportButton(
                          'Call Support',
                          Icons.phone_outlined,
                          Colors.green,
                          _callSupport,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // FAQ List
            Expanded(
              child: _filteredFaqs.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _filteredFaqs.length,
                      itemBuilder: (context, index) {
                        return _buildFaqCard(_filteredFaqs[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickSupportButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFaqCard(FaqItem faq) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        title: Text(
          faq.question,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getCategoryColor(faq.category).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            faq.category,
            style: TextStyle(
              fontSize: 12,
              color: _getCategoryColor(faq.category),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              faq.answer,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No FAQ found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or category filter',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _showContactSupport,
            icon: const Icon(Icons.support_agent),
            label: const Text('Contact Support'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Booking':
        return Colors.blue;
      case 'Payments':
        return Colors.orange;
      case 'Rewards':
        return Colors.amber;
      case 'Technical':
        return Colors.red;
      case 'Account':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  void _startLiveChat() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildChatModal(),
    );
  }

  void _callSupport() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.phone, color: Color(0xFF4CAF50)),
            SizedBox(width: 8),
            Text('Call Support'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Our support team is available:'),
            SizedBox(height: 8),
            Text('📞 +44 20 1234 5678'),
            SizedBox(height: 4),
            Text('🕐 Mon-Fri: 8AM-8PM'),
            Text('🕐 Sat-Sun: 9AM-5PM'),
            SizedBox(height: 12),
            Text(
              'Average wait time: 2-3 minutes',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Opening phone dialer... 📞'),
                  backgroundColor: Color(0xFF4CAF50),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              foregroundColor: Colors.white,
            ),
            child: const Text('Call Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildChatModal() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.support_agent,
                    color: Color(0xFF4CAF50),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'BinGo Support',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'Usually responds in a few minutes',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
          ),
          
          // Chat messages
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildChatMessage(
                  'Hello! 👋 How can I help you today?',
                  isFromSupport: true,
                  time: 'Just now',
                ),
                const SizedBox(height: 12),
                _buildQuickReplyButtons(),
              ],
            ),
          ),
          
          // Message input
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: Border(top: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFF4CAF50),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Message sent! We\'ll respond shortly. 💬'),
                          backgroundColor: Color(0xFF4CAF50),
                        ),
                      );
                    },
                    icon: const Icon(Icons.send, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatMessage(String message, {required bool isFromSupport, required String time}) {
    return Row(
      mainAxisAlignment: isFromSupport ? MainAxisAlignment.start : MainAxisAlignment.end,
      children: [
        if (isFromSupport) ...[
          const CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFF4CAF50),
            child: Icon(Icons.support_agent, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isFromSupport ? Colors.grey[100] : const Color(0xFF4CAF50),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: TextStyle(
                    color: isFromSupport ? Colors.black87 : Colors.white,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    color: isFromSupport ? Colors.grey[600] : Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickReplyButtons() {
    final quickReplies = [
      'Book a pickup',
      'Check my points',
      'Report an issue',
      'Billing question',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick replies:',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: quickReplies.map((reply) {
            return InkWell(
              onTap: () {
                // Handle quick reply
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF4CAF50)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  reply,
                  style: const TextStyle(
                    color: Color(0xFF4CAF50),
                    fontSize: 12,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void _showContactSupport() {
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
                'Contact Support',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _buildContactOption(
                'Live Chat',
                'Get instant help from our support team',
                Icons.chat_bubble_outline,
                Colors.blue,
                _startLiveChat,
              ),
              const SizedBox(height: 12),
              _buildContactOption(
                'Phone Support',
                '+44 20 1234 5678 • Mon-Sun 8AM-8PM',
                Icons.phone_outlined,
                Colors.green,
                _callSupport,
              ),
              const SizedBox(height: 12),
              _buildContactOption(
                'Email Support',
                'support@bingo-app.com • 24h response time',
                Icons.email_outlined,
                Colors.orange,
                () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Opening email app... 📧'),
                      backgroundColor: Color(0xFF4CAF50),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactOption(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[200]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey[400],
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

// Data models
class FaqItem {
  final String question;
  final String answer;
  final String category;
  final List<String> keywords;

  FaqItem({
    required this.question,
    required this.answer,
    required this.category,
    required this.keywords,
  });
}
