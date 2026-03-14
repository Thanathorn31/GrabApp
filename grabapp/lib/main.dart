import 'package:flutter/material.dart';

void main() {
  runApp(const GrabApp());
}

// ─────────────────────────────────────────────
// App Entry
// ─────────────────────────────────────────────
class GrabApp extends StatelessWidget {
  const GrabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00B14F)),
        useMaterial3: true,
      ),
      home: const GrabHomeScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// Data Model
// ─────────────────────────────────────────────
class ServiceItem {
  final String icon;
  final String name;
  final String? badge;

  const ServiceItem({
    required this.icon,
    required this.name,
    this.badge,
  });
}

// ─────────────────────────────────────────────
// Data List
// ─────────────────────────────────────────────
const List<ServiceItem> kServices = [
  ServiceItem(icon: '🍔', name: 'Food',       badge: 'MEGA'),
  ServiceItem(icon: '🛵', name: 'Transport',  badge: 'ถูกกกก'),
  ServiceItem(icon: '📦', name: 'Express'),
  ServiceItem(icon: '🛒', name: 'Mart'),
  ServiceItem(icon: '🍽', name: 'Dine Out'),
  ServiceItem(icon: '📅', name: 'Ride later'),
  ServiceItem(icon: 'G',  name: 'GrabCoins'),
  ServiceItem(icon: '⠿',  name: 'All'),
];

// ─────────────────────────────────────────────
// Main Screen
// ─────────────────────────────────────────────
class GrabHomeScreen extends StatefulWidget {
  const GrabHomeScreen({super.key});

  @override
  State<GrabHomeScreen> createState() => _GrabHomeScreenState();
}

class _GrabHomeScreenState extends State<GrabHomeScreen> {
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const GrabHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  const ServiceGridCard(),
                  const SizedBox(height: 12),
                  const QuickLinksRow(),
                  const SizedBox(height: 12),
                  const PromoSection(),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: GrabBottomNavBar(
        selectedIndex: _selectedNavIndex,
        onTap: (i) => setState(() => _selectedNavIndex = i),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Header
// ─────────────────────────────────────────────
class GrabHeader extends StatelessWidget {
  const GrabHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF00B14F), Color(0xFF00C853), Color(0xFF26D6B4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 16,
        right: 16,
        bottom: 16,
      ),
      child: Row(
        children: [
          // Scan Button
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.grid_view_rounded, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),

          // Search Bar
          Expanded(
            child: Container(
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const Icon(Icons.search, size: 16, color: Color(0xFF999999)),
                  const SizedBox(width: 8),
                  Text(
                    'pizza',
                    style: TextStyle(fontSize: 14, color: Colors.grey[400]),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Avatar
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Service Grid Card
// ─────────────────────────────────────────────
class ServiceGridCard extends StatelessWidget {
  const ServiceGridCard({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final int crossAxisCount = width >= 600 ? 8 : 4;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: 0.75,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: kServices.length,
        itemBuilder: (context, index) {
          return ServiceGridItem(item: kServices[index]);
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Service Grid Item
// ─────────────────────────────────────────────
class ServiceGridItem extends StatelessWidget {
  final ServiceItem item;

  const ServiceGridItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: item.name == 'GrabCoins'
                      ? const Color(0xFFFFF7E0)
                      : const Color(0xFFE8F9F1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: item.icon == 'G'
                      ? const Text(
                          'G',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFF5A623),
                          ),
                        )
                      : Text(item.icon, style: const TextStyle(fontSize: 22)),
                ),
              ),

              // Badge
              if (item.badge != null)
                Positioned(
                  top: -6,
                  left: -6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF6B35),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item.badge!,
                      style: const TextStyle(
                        fontSize: 7,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),

          Text(
            item.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF333333),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Quick Links Row
// ─────────────────────────────────────────────
class QuickLinksRow extends StatelessWidget {
  const QuickLinksRow({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Row(
      children: [
        Expanded(
          child: QuickLinkCard(
            label: 'View Balance',
            title: 'GrabPay Wallet',
            icon: Icons.account_balance_wallet_rounded,
            iconColor: const Color(0xFF00B14F),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: QuickLinkCard(
            label: 'Schedule',
            title: 'Ride to airport',
            icon: Icons.calendar_month_rounded,
            iconColor: const Color(0xFF5B8AF5),
          ),
        ),
        // Extra card บน tablet/desktop
        if (width >= 600) ...[
          const SizedBox(width: 8),
          Expanded(
            child: QuickLinkCard(
              label: 'Rewards',
              title: 'GrabRewards',
              icon: Icons.card_giftcard_rounded,
              iconColor: const Color(0xFFFF6B35),
            ),
          ),
        ],
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Quick Link Card
// ─────────────────────────────────────────────
class QuickLinkCard extends StatelessWidget {
  final String label;
  final String title;
  final IconData icon;
  final Color iconColor;

  const QuickLinkCard({
    super.key,
    required this.label,
    required this.title,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 10, color: Color(0xFF888888)),
              ),
              const SizedBox(height: 2),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF222222),
                ),
              ),
            ],
          ),
          Icon(icon, color: iconColor, size: 22),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Data Model
// ─────────────────────────────────────────────
class PromoItem {
  final String emoji;
  final Color bgColor;
  final String title;
  final String subtitle;
  final String discount;

  const PromoItem({
    required this.emoji,
    required this.bgColor,
    required this.title,
    required this.subtitle,
    required this.discount,
  });
}

// ─────────────────────────────────────────────
// Data List
// ─────────────────────────────────────────────
const List<PromoItem> kPromos = [
  PromoItem(
    emoji: '🍗',
    bgColor: Color(0xFFC8102E),
    title: 'Hot deal, up to 50% off',
    subtitle: 'KFC',
    discount: 'Up to 50% off',
  ),
  PromoItem(
    emoji: '🍕',
    bgColor: Color(0xFFFF6B35),
    title: 'Buy 1 Get 1 Free',
    subtitle: 'The Pizza Company',
    discount: 'Buy 1 Get 1',
  ),
  PromoItem(
    emoji: '☕',
    bgColor: Color(0xFF5C3D2E),
    title: 'Free delivery today',
    subtitle: 'Amazon Coffee',
    discount: 'Free delivery',
  ),
];

// ─────────────────────────────────────────────
// Widget: Promo Section
// ─────────────────────────────────────────────
class PromoSection extends StatelessWidget {
  const PromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isWide = width >= 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Order now',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF222222),
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Row(
                children: [
                  Text(
                    'See all',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF00B14F),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Color(0xFF00B14F), size: 16),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Promo Cards — Grid บน tablet/desktop, Horizontal scroll บน mobile
        if (isWide)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.0,
            ),
            itemCount: kPromos.length,
            itemBuilder: (context, index) => PromoCard(promo: kPromos[index]),
          )
        else
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kPromos.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) => SizedBox(
                width: 240,
                child: PromoCard(promo: kPromos[index]),
              ),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Promo Card
// ─────────────────────────────────────────────
class PromoCard extends StatelessWidget {
  final PromoItem promo;

  const PromoCard({super.key, required this.promo});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image section
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(color: promo.bgColor),
                  Center(
                    child: Text(promo.emoji, style: const TextStyle(fontSize: 48)),
                  ),
                  // Discount badge
                  Positioned(
                    bottom: 8,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.55),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        promo.discount,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Info section
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    promo.title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF222222),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F0F0),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Ad',
                          style: TextStyle(fontSize: 9, color: Color(0xFF888888)),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        promo.subtitle,
                        style: const TextStyle(fontSize: 11, color: Color(0xFF888888)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Bottom Navigation Bar
// ─────────────────────────────────────────────
class GrabBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const GrabBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE), width: 0.5)),
      ),
      child: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: const Color(0xFF00B14F),
        unselectedItemColor: const Color(0xFFAAAAAA),
        selectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.explore_outlined),
                Positioned(
                  top: -2, right: -2,
                  child: Container(
                    width: 7, height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF3B30),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            label: 'Discover',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.attach_money_rounded),
            label: 'Finance',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.bar_chart_rounded),
                Positioned(
                  top: -2, right: -2,
                  child: Container(
                    width: 7, height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFF00B14F),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            label: 'Activity',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.chat_bubble_outline_rounded),
                Positioned(
                  top: -4, right: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF3B30),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '4',
                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            label: 'Messages',
          ),
        ],
      ),
    );
  }
}