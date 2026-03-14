import 'package:flutter/material.dart';

void main() {
  runApp(const GrabApp());
}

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

class GrabHomeScreen extends StatelessWidget {
  const GrabHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const GrabHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(children: [const ServiceGridCard()]),
            ),
          ),
        ],
      ),
    );
  }
}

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
            child: const Icon(
              Icons.grid_view_rounded,
              color: Colors.white,
              size: 18,
            ),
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
