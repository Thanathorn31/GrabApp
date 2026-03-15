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
// Nav Items Data
// ─────────────────────────────────────────────
class NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final int? badge;
  final bool hasDot;
  final Color dotColor;

  const NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.badge,
    this.hasDot = false,
    this.dotColor = const Color(0xFFFF3B30),
  });
}

const List<NavItem> kNavItems = [
  NavItem(
    icon: Icons.home_outlined,
    activeIcon: Icons.home_filled,
    label: 'Home',
  ),
  NavItem(
    icon: Icons.explore_outlined,
    activeIcon: Icons.explore,
    label: 'Discover',
    hasDot: true,
    dotColor: Color(0xFFFF3B30),
  ),
  NavItem(
    icon: Icons.attach_money_rounded,
    activeIcon: Icons.attach_money_rounded,
    label: 'Finance',
  ),
  NavItem(
    icon: Icons.bar_chart_outlined,
    activeIcon: Icons.bar_chart_rounded,
    label: 'Activity',
    hasDot: true,
    dotColor: Color(0xFF00B14F),
  ),
  NavItem(
    icon: Icons.chat_bubble_outline_rounded,
    activeIcon: Icons.chat_bubble_rounded,
    label: 'Messages',
    badge: 4,
  ),
];

// ─────────────────────────────────────────────
// Main Screen — Responsive Layout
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
    final double width = MediaQuery.of(context).size.width;
    final bool isDesktop = width >= 900;

    return Scaffold(
      body: isDesktop
          // ── Desktop: Side Navbar + Content ──────────────────
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GrabSideNavBar(
                  selectedIndex: _selectedNavIndex,
                  onTap: (i) => setState(() => _selectedNavIndex = i),
                ),
                // Content column ขวามือ — header + scroll content
                Expanded(
                  child: Column(
                    children: [
                      const GrabHeader(),
                      Expanded(child: _buildScrollContent()),
                    ],
                  ),
                ),
              ],
            )
          // ── Mobile/Tablet: Normal Column ─────────────────────
          : Column(
              children: [
                const GrabHeader(),
                Expanded(child: _buildScrollContent()),
              ],
            ),

      // Bottom nav เฉพาะ mobile/tablet
      bottomNavigationBar: isDesktop
          ? null
          : GrabBottomNavBar(
              selectedIndex: _selectedNavIndex,
              onTap: (i) => setState(() => _selectedNavIndex = i),
            ),
    );
  }

  Widget _buildScrollContent() {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                const ServiceGridCard(),
                const SizedBox(height: 12),
                const QuickLinksRow(),
                const SizedBox(height: 12),
                const PromoSection(),
                const SizedBox(height: 12),
                const MegaSaleSection(),
                const SizedBox(height: 12),
                const HotDealSection(),
                const SizedBox(height: 12),
                const DineOutSection(),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Side Nav Bar (Desktop)
// ─────────────────────────────────────────────
class GrabSideNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const GrabSideNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Color(0xFFEEEEEE), width: 0.5)),
      ),
      child: Column(
        children: [
          // Top padding (status bar)
          SizedBox(height: MediaQuery.of(context).padding.top + 16),

          // Grab Logo
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00B14F), Color(0xFF26D6B4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.grid_view_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(height: 24),

          // Nav Items
          Expanded(
            child: Column(
              children: List.generate(kNavItems.length, (index) {
                final item = kNavItems[index];
                final bool isActive = selectedIndex == index;
                return _SideNavItem(
                  item: item,
                  isActive: isActive,
                  onTap: () => onTap(index),
                );
              }),
            ),
          ),

          // Profile avatar at bottom
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F9F1),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF00B14F), width: 1.5),
              ),
              child: const Icon(
                Icons.person,
                color: Color(0xFF00B14F),
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Single Side Nav Item
// ─────────────────────────────────────────────
class _SideNavItem extends StatelessWidget {
  final NavItem item;
  final bool isActive;
  final VoidCallback onTap;

  const _SideNavItem({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFE8F9F1) : Colors.transparent,
          border: isActive
              ? const Border(
                  left: BorderSide(color: Color(0xFF00B14F), width: 3),
                )
              : null,
        ),
        child: Column(
          children: [
            // Icon with badge/dot
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  isActive ? item.activeIcon : item.icon,
                  color: isActive
                      ? const Color(0xFF00B14F)
                      : const Color(0xFFAAAAAA),
                  size: 24,
                ),
                // Badge number
                if (item.badge != null)
                  Positioned(
                    top: -4,
                    right: -8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF3B30),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${item.badge}',
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                // Dot indicator
                if (item.hasDot)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: item.dotColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            // Label
            Text(
              item.label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w500,
                color: isActive
                    ? const Color(0xFF00B14F)
                    : const Color(0xFFAAAAAA),
              ),
            ),
          ],
        ),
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
    final bool isDesktop = MediaQuery.of(context).size.width >= 900;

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
          // ซ่อน scan button บน desktop เพราะมี logo ใน Side navbar แล้ว
          if (!isDesktop)
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.grid_view_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          if (!isDesktop) const SizedBox(width: 10),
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
          // ซ่อน avatar บน desktop เพราะมีอยู่ใน Side navbar แล้ว
          if (!isDesktop)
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
// Data Model
// ─────────────────────────────────────────────
class ServiceItem {
  final String icon;
  final String name;
  final String? badge;
  const ServiceItem({required this.icon, required this.name, this.badge});
}

const List<ServiceItem> kServices = [
  ServiceItem(icon: '🍔', name: 'Food', badge: 'MEGA'),
  ServiceItem(icon: '🛵', name: 'Transport', badge: 'ถูกกกก'),
  ServiceItem(icon: '📦', name: 'Express'),
  ServiceItem(icon: '🛒', name: 'Mart'),
  ServiceItem(icon: '🍽', name: 'Dine Out'),
  ServiceItem(icon: '📅', name: 'Ride later'),
  ServiceItem(icon: 'G', name: 'GrabCoins'),
  ServiceItem(icon: '⠿', name: 'All'),
];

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
        itemBuilder: (context, index) =>
            ServiceGridItem(item: kServices[index]),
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
              if (item.badge != null)
                Positioned(
                  top: -6,
                  left: -6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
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
// Shared: Section Header
// ─────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF222222),
            ),
          ),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF00B14F), width: 1.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward,
              color: Color(0xFF00B14F),
              size: 16,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Data: Promo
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
              itemBuilder: (context, index) =>
                  SizedBox(width: 240, child: PromoCard(promo: kPromos[index])),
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
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(color: promo.bgColor),
                  Center(
                    child: Text(
                      promo.emoji,
                      style: const TextStyle(fontSize: 48),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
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
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F0F0),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Ad',
                          style: TextStyle(
                            fontSize: 9,
                            color: Color(0xFF888888),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        promo.subtitle,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF888888),
                        ),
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
// Data: Mega Sale
// ─────────────────────────────────────────────
class MegaSaleItem {
  final String emoji;
  final Color bgColor;
  final String title;
  final String subtitle;
  const MegaSaleItem({
    required this.emoji,
    required this.bgColor,
    required this.title,
    required this.subtitle,
  });
}

const List<MegaSaleItem> kMegaSales = [
  MegaSaleItem(
    emoji: '🔥',
    bgColor: Color(0xFF4CAF50),
    title: 'Get up to 80%* off',
    subtitle: 'เก็บ โค้ด · MEGA',
  ),
  MegaSaleItem(
    emoji: '🥩',
    bgColor: Color(0xFF2196F3),
    title: 'MK Restaurants',
    subtitle: 'เก็บ โค้ด · MEGA',
  ),
  MegaSaleItem(
    emoji: '🍦',
    bgColor: Color(0xFFFF5722),
    title: 'Dairy Queen',
    subtitle: 'เก็บ โค้ด · MEGA',
  ),
  MegaSaleItem(
    emoji: '🍜',
    bgColor: Color(0xFF9C27B0),
    title: 'Shabushi',
    subtitle: 'เก็บ โค้ด · MEGA',
  ),
];

// ─────────────────────────────────────────────
// Widget: Mega Sale Section
// ─────────────────────────────────────────────
class MegaSaleSection extends StatelessWidget {
  const MegaSaleSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isWide = width >= 600;

    Widget buildCard(MegaSaleItem item) => ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                color: item.bgColor,
                child: Center(
                  child: Text(item.emoji, style: const TextStyle(fontSize: 44)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF222222),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF888888),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'GrabFood Mega Sale ถูกกว่าชั่วร์*'),
        if (isWide)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: width >= 900 ? 4 : 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.0,
            ),
            itemCount: kMegaSales.length,
            itemBuilder: (context, index) => buildCard(kMegaSales[index]),
          )
        else
          SizedBox(
            height: 160,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kMegaSales.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) => SizedBox(
                width: (width - 12 * 2 - 10 * 2) / 2.5,
                child: buildCard(kMegaSales[index]),
              ),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Hot Deal Section
// ─────────────────────────────────────────────
class HotDealSection extends StatelessWidget {
  const HotDealSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Hot deal this week'),
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 160,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ดีลลดแรงวีคนี้',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _buildPriceTag('ลด 60%', '99 บ.'),
                      const SizedBox(width: 8),
                      _buildPriceTag('159 บ.*', '273 บ.'),
                      const SizedBox(width: 8),
                      _buildPriceTag('219 บ.*', '312 บ.'),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Claim 'MEGA' code + choose discount code",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriceTag(String price, String original) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            price,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          Text(
            original,
            style: TextStyle(
              fontSize: 10,
              color: Colors.white.withOpacity(0.7),
              decoration: TextDecoration.lineThrough,
              decorationColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Data: Dine Out
// ─────────────────────────────────────────────
class DineOutItem {
  final String emoji;
  final Color bgColor;
  final String title;
  final String subtitle;
  const DineOutItem({
    required this.emoji,
    required this.bgColor,
    required this.title,
    required this.subtitle,
  });
}

const List<DineOutItem> kDineOuts = [
  DineOutItem(
    emoji: '🍽',
    bgColor: Color(0xFFFF9800),
    title: 'วันพุธ วัน Dine Out',
    subtitle: 'กินที่ร้าน · ลดสูงสุด 50%*',
  ),
  DineOutItem(
    emoji: '🎟',
    bgColor: Color(0xFFFF5722),
    title: 'ผู้ใช้ใหม่',
    subtitle: 'ใส่โค้ด · NEWWED',
  ),
  DineOutItem(
    emoji: '🏷',
    bgColor: Color(0xFF4CAF50),
    title: 'ผู้ใช้ทั่วไป',
    subtitle: 'ใส่โค้ด · WED',
  ),
  DineOutItem(
    emoji: '🥂',
    bgColor: Color(0xFF3F51B5),
    title: 'Premium members',
    subtitle: 'ใส่โค้ด · WEDPREM',
  ),
];

// ─────────────────────────────────────────────
// Widget: Dine Out Section
// ─────────────────────────────────────────────
class DineOutSection extends StatelessWidget {
  const DineOutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isWide = width >= 600;

    Widget buildCard(DineOutItem item) => ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                color: item.bgColor,
                child: Center(
                  child: Text(item.emoji, style: const TextStyle(fontSize: 44)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF222222),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF888888),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Dine Out Wednesday'),
        if (isWide)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: width >= 900 ? 4 : 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.0,
            ),
            itemCount: kDineOuts.length,
            itemBuilder: (context, index) => buildCard(kDineOuts[index]),
          )
        else
          SizedBox(
            height: 160,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kDineOuts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) => SizedBox(
                width: (width - 12 * 2 - 10 * 2) / 2.5,
                child: buildCard(kDineOuts[index]),
              ),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Widget: Bottom Navigation Bar (mobile/tablet)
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
        selectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: List.generate(kNavItems.length, (index) {
          final item = kNavItems[index];
          return BottomNavigationBarItem(
            label: item.label,
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(item.icon),
                if (item.badge != null)
                  Positioned(
                    top: -4,
                    right: -8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF3B30),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${item.badge}',
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                if (item.hasDot)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: item.dotColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
