import 'package:flutter/material.dart';

class RewardsWalletScreen extends StatefulWidget {
  const RewardsWalletScreen({super.key});

  @override
  State<RewardsWalletScreen> createState() => _RewardsWalletScreenState();
}

class _RewardsWalletScreenState extends State<RewardsWalletScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _pointsController;
  late Animation<double> _slideAnimation;
  late Animation<double> _pointsAnimation;

  int _currentPoints = 2450;
  int _lifetimePoints = 8750;
  String _currentTier = "Eco Warrior";
  int _pointsToNextTier = 550;
  String _nextTier = "Planet Champion";

  final List<Map<String, dynamic>> _badges = [
    {
      'id': 'first_pickup',
      'name': 'First Steps',
      'description': 'Complete your first pickup',
      'icon': Icons.play_arrow,
      'color': Colors.green,
      'earned': true,
      'date': DateTime.now().subtract(const Duration(days: 25)),
      'points': 50,
    },
    {
      'id': 'week_streak',
      'name': 'Weekly Warrior',
      'description': 'Complete 7 pickups in one week',
      'icon': Icons.calendar_view_week,
      'color': Colors.blue,
      'earned': true,
      'date': DateTime.now().subtract(const Duration(days: 12)),
      'points': 150,
    },
    {
      'id': 'heavy_lifter',
      'name': 'Heavy Lifter',
      'description': 'Single pickup over 20kg',
      'icon': Icons.fitness_center,
      'color': Colors.orange,
      'earned': true,
      'date': DateTime.now().subtract(const Duration(days: 8)),
      'points': 100,
    },
    {
      'id': 'eco_champion',
      'name': 'Eco Champion',
      'description': 'Save 50kg of CO₂',
      'icon': Icons.eco,
      'color': Colors.teal,
      'earned': true,
      'date': DateTime.now().subtract(const Duration(days: 3)),
      'points': 300,
    },
    {
      'id': 'month_master',
      'name': 'Monthly Master',
      'description': 'Complete 15 pickups in one month',
      'icon': Icons.star,
      'color': Colors.purple,
      'earned': false,
      'progress': 12,
      'target': 15,
      'points': 500,
    },
    {
      'id': 'variety_collector',
      'name': 'Variety Collector',
      'description': 'Use all three pickup types',
      'icon': Icons.category,
      'color': Colors.indigo,
      'earned': false,
      'progress': 2,
      'target': 3,
      'points': 200,
    },
  ];

  final List<Map<String, dynamic>> _rewards = [
    {
      'id': 'discount_5',
      'name': '£5 Off Next Service',
      'description': 'Discount on premium pickup services',
      'cost': 500,
      'type': 'discount',
      'icon': Icons.local_offer,
      'color': Colors.green,
      'available': true,
    },
    {
      'id': 'tree_plant',
      'name': 'Plant a Tree',
      'description': 'Plant one tree in your name',
      'cost': 750,
      'type': 'donation',
      'icon': Icons.park,
      'color': Colors.green[700]!,
      'available': true,
    },
    {
      'id': 'priority_pickup',
      'name': 'Priority Pickup',
      'description': 'Skip the queue for your next pickup',
      'cost': 300,
      'type': 'service',
      'icon': Icons.flash_on,
      'color': Colors.orange,
      'available': true,
    },
    {
      'id': 'charity_donation',
      'name': 'Charity Donation',
      'description': 'Donate £10 to environmental charity',
      'cost': 1000,
      'type': 'donation',
      'icon': Icons.favorite,
      'color': Colors.red,
      'available': true,
    },
    {
      'id': 'premium_month',
      'name': 'Premium Month',
      'description': 'One month of premium features',
      'cost': 2000,
      'type': 'upgrade',
      'icon': Icons.workspace_premium,
      'color': Colors.purple,
      'available': true,
    },
    {
      'id': 'eco_kit',
      'name': 'Eco Starter Kit',
      'description': 'Reusable bags and containers',
      'cost': 1500,
      'type': 'physical',
      'icon': Icons.shopping_bag,
      'color': Colors.blue,
      'available': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _pointsController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _slideAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    _pointsAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _pointsController,
      curve: Curves.easeInOut,
    ));
    
    _startAnimations();
  }

  void _startAnimations() async {
    _slideController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _pointsController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _pointsController.dispose();
    super.dispose();
  }

  void _redeemReward(Map<String, dynamic> reward) {
    if (!reward['available'] || _currentPoints < reward['cost']) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            !reward['available'] 
              ? 'This reward is currently unavailable'
              : 'Not enough points to redeem this reward',
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Redeem ${reward['name']}?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('This will cost ${reward['cost']} points.'),
            const SizedBox(height: 8),
            Text('You will have ${_currentPoints - reward['cost']} points remaining.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _currentPoints -= reward['cost'] as int;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${reward['name']} redeemed successfully!'),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
            ),
            child: const Text('Redeem'),
          ),
        ],
      ),
    );
  }

  double _getTierProgress() {
    final totalForNextTier = (_lifetimePoints - _pointsToNextTier + 1000);
    return (_lifetimePoints / totalForNextTier).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Rewards Wallet',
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
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('How It Works'),
                  content: const Text(
                    'Earn points by completing pickups and achieving eco-goals. '
                    'Redeem points for discounts, donations, and exclusive rewards. '
                    'Complete challenges to unlock badges and climb the tiers!',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Got it'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _slideAnimation,
        child: CustomScrollView(
          slivers: [
            // Points Balance Card
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(20),
                child: AnimatedBuilder(
                  animation: _pointsAnimation,
                  builder: (context, child) {
                    return Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.deepPurple,
                            Colors.deepPurple[300]!,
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
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.stars,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Your Points',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      'Available to spend',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                (_currentPoints * _pointsAnimation.value).toInt().toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'pts',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Lifetime: $_lifetimePoints pts',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            // Tier Progress
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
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
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.amber.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.military_tech,
                            color: Colors.amber,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Current Tier: $_currentTier',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '$_pointsToNextTier points to $_nextTier',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: _getTierProgress(),
                      backgroundColor: Colors.grey[200],
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.amber),
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // Section Header - Badges
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Achievements',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            // Badges Grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final badge = _badges[index];
                    return _buildBadgeCard(badge);
                  },
                  childCount: _badges.length,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 32)),

            // Section Header - Rewards
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Redeem Rewards',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            // Rewards List
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final reward = _rewards[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                    child: _buildRewardCard(reward),
                  );
                },
                childCount: _rewards.length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildBadgeCard(Map<String, dynamic> badge) {
    final isEarned = badge['earned'] as bool;
    final progress = badge['progress'] as int?;
    final target = badge['target'] as int?;
    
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
        border: isEarned 
          ? Border.all(color: badge['color'], width: 2)
          : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showBadgeDetails(badge),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon Section - Fixed size
                SizedBox(
                  height: 60,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: isEarned 
                            ? badge['color'].withValues(alpha: 0.1) 
                            : Colors.grey[200],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          badge['icon'],
                          color: isEarned ? badge['color'] : Colors.grey[400],
                          size: 22,
                        ),
                      ),
                      if (isEarned)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 10,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                
                // Text Section - Flexible
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        badge['name'],
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: isEarned ? Colors.black87 : Colors.grey[600],
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      
                      // Progress Section - Only if not earned
                      if (!isEarned && progress != null && target != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          '$progress/$target',
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.grey[500],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: LinearProgressIndicator(
                            value: progress / target,
                            backgroundColor: Colors.grey[200],
                            valueColor: AlwaysStoppedAnimation<Color>(badge['color']),
                            minHeight: 2,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRewardCard(Map<String, dynamic> reward) {
    final canAfford = _currentPoints >= reward['cost'];
    final isAvailable = reward['available'] as bool;
    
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
          onTap: () => _redeemReward(reward),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: reward['color'].withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    reward['icon'],
                    color: reward['color'],
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reward['name'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isAvailable ? Colors.black87 : Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reward['description'],
                        style: TextStyle(
                          fontSize: 14,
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
                      '${reward['cost']} pts',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: canAfford && isAvailable 
                          ? Colors.deepPurple 
                          : Colors.grey[500],
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (!isAvailable)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Coming Soon',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    else if (!canAfford)
                      Icon(
                        Icons.lock,
                        color: Colors.grey[400],
                        size: 16,
                      )
                    else
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.deepPurple,
                        size: 16,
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

  void _showBadgeDetails(Map<String, dynamic> badge) {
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
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: badge['color'].withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  badge['icon'],
                  color: badge['color'],
                  size: 40,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                badge['name'],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                badge['description'],
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              if (badge['earned']) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 8),
                          Text(
                            'Achievement Unlocked!',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Earned ${badge['points']} points',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Progress: ${badge['progress']}/${badge['target']}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: badge['progress'] / badge['target'],
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(badge['color']),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Reward: ${badge['points']} points',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
