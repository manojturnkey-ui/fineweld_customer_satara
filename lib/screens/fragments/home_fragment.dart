import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../controller/product_controller.dart';
import '../../controller/ticket_controller.dart';
import '../product_detail.dart';
import '../ticket_detail.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const DashboardApp());
}

class DashboardApp extends StatelessWidget {
  const DashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool loadingProducts = true;
  List<dynamic> products = [];
  int? partyId;

  bool loadingTickets = true;
  List<dynamic> tickets = [];

  @override
  void initState() {
    super.initState();
    loadPartyAndProducts();
  }

  Future<void> loadPartyAndProducts() async {
    final prefs = await SharedPreferences.getInstance();

    partyId = prefs.getInt('party_id');

    print("Stored party_id = $partyId");

    if (partyId != null) {
      await fetchMyProducts();
      await fetchMyTickets();
    } else {
      loadingProducts = false;
      loadingTickets = false;
    }
  }

  Future<void> fetchMyProducts() async {
    print("Sending party_id = $partyId");

    final result = await ProductController.myProducts(partyId!);

    print("API result = $result");

    setState(() {
      products = result;
      loadingProducts = false;
    });
  }

  Future<void> fetchMyTickets() async {
    final result = await TicketController.myActiveTickets(partyId!);

    setState(() {
      tickets = result;
      loadingTickets = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Professional Banner Carousel
              const SizedBox(height: 20),
              SizedBox(height: 180, child: BannerCarousel()),

              const SizedBox(height: 24),

              // Rest of the dashboard content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: _ActionButton(
                            icon: Icons.add_circle_outline,
                            label: 'Add Products',
                            backgroundColor: const Color(0xFF5CABD3),
                            iconColor: Colors.white,
                            textColor: Colors.white,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _ActionButton(
                            icon: Icons.headset_mic_outlined,
                            label: 'Get Support',
                            backgroundColor: const Color(0xFF008000),
                            iconColor: Colors.white,
                            textColor: Colors.white,
                            onTap: () {},
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // My Products Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'My Products',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A2332),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'View All',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF42A5F5),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Product Cards
                    SizedBox(
                      height: 240,
                      child: loadingProducts
                          ? const Center(child: CircularProgressIndicator())
                          : products.isEmpty
                          ? const Center(child: Text("No products found"))
                          : ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: products.length,
                              itemBuilder: (context, index) {
                                final p = products[index];

                                return Padding(
                                  padding: const EdgeInsets.only(right: 16),
                                  child: ProductCard(
                                    productName: p['product_name'] ?? '-',
                                    serialNumber: "S/N: ${p['serial_number']}",
                                    imagePath:
                                        "https://fineweilds.turnkeyinfotech.live/${p['product_image']}",
                                    product: p,
                                    isActive: true,
                                    backgroundColor: Colors.white,
                                  ),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 20),
                    // Active Tickets Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Active Tickets',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A2332),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'History',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF42A5F5),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    // Ticket Card
                    loadingTickets
                        ? const Center(child: CircularProgressIndicator())
                        : tickets.isEmpty
                        ? const Text("No active tickets")
                        : Column(
                            children: tickets.map((t) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: TicketCard(
                                  ticketId: t['id'].toString(),
                                  ticketNo: t['ticket_number']?.toString() ?? 'NO TICKET NO',
                                  title: t['product_name'] ?? 'Support Ticket',
                                  status: t['status'] ?? 'OPEN',
                                  updatedTime: t['updated_at'] ?? '',
                                  problem: t['problem'] ?? '',
                                ),
                              );
                            }).toList(),
                          ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Professional Banner Carousel
class BannerCarousel extends StatefulWidget {
  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  late PageController _pageController;
  int _currentPage = 0;
  final List<BannerData> _banners = [
    BannerData(
      title: "Upcoming Maintenance",
      description: "ArcMaster 3000 due for inspection on Dec 15, 2024",
      gradient: const LinearGradient(
        colors: [Color(0xFF667eea), Color(0xFF764ba2)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      icon: Icons.calendar_today_rounded,
    ),
    BannerData(
      title: "Warranty Expiring Soon",
      description: "Plasma Cutter Pro warranty expires in 18 days",
      gradient: const LinearGradient(
        colors: [Color(0xFFf093fb), Color(0xFFf5576c)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      icon: Icons.security_rounded,
    ),
    BannerData(
      title: "Service Reminder",
      description: "Schedule annual servicing to avoid downtime",
      gradient: const LinearGradient(
        colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      icon: Icons.notifications_active_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: 0,
      viewportFraction: 0.9, // Shows peek of next card
    );

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _startAutoScroll();
      }
    });
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _currentPage = (_currentPage + 1) % _banners.length;
        });
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOutCubic,
        );
        _startAutoScroll();
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: _banners.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ProfessionalBannerCard(data: _banners[index]),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        // Page Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 8,
              width: _currentPage == index ? 24 : 8,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? const Color(0xFF667eea)
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class BannerData {
  final String title;
  final String description;
  final LinearGradient gradient;
  final IconData icon;

  BannerData({
    required this.title,
    required this.description,
    required this.gradient,
    required this.icon,
  });
}

class ProfessionalBannerCard extends StatelessWidget {
  final BannerData data;

  const ProfessionalBannerCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: data.gradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: data.gradient.colors.first.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -30,
            right: -30,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            bottom: -20,
            left: -20,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              children: [
                // Icon Container
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(data.icon, color: Colors.white, size: 32),
                ),

                const SizedBox(width: 20),

                // Text Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        data.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        data.description,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Arrow indicator
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.white.withOpacity(0.7),
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color iconColor;
  final Color textColor;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.iconColor,
    this.textColor = const Color(0xFF1A2332),
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(height: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String productName;
  final String serialNumber;
  final String imagePath;
  final Map<String, dynamic> product;
  final bool isActive;
  final Color backgroundColor;
  final bool isBlueProduct;

  const ProductCard({
    super.key,
    required this.productName,
    required this.serialNumber,
    required this.imagePath,
    required this.product,
    this.isActive = false,
    this.backgroundColor = Colors.white,
    this.isBlueProduct = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isBlueProduct ? Colors.white : const Color(0xFF1A2332);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Product Image Section (FIXED)
            Container(
              height: 140,
              decoration: BoxDecoration(
                color: isBlueProduct
                    ? const Color(0xFF2A3542)
                    : const Color(0xFFF5F7FA),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    child: imagePath.isNotEmpty
                        ? Image.network(
                            imagePath,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 140,
                            errorBuilder: (context, error, stackTrace) =>
                                const Center(
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 60,
                                  ),
                                ),
                          )
                        : const Center(
                            child: Icon(Icons.image_not_supported, size: 60),
                          ),
                  ),

                  if (isActive)
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4DD0E1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'ACTIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // ✅ Product Details
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    serialNumber,
                    style: TextStyle(
                      fontSize: 13,
                      color: textColor.withOpacity(0.6),
                    ),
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

class TicketCard extends StatelessWidget {
  final String ticketId;
  final String ticketNo;
  final String title;
  final String status;
  final String updatedTime;
  final String problem;

  const TicketCard({
    Key? key,
    required this.ticketId,
    required this.ticketNo,
    required this.title,
    required this.status,
    required this.updatedTime,
    required this.problem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final statusColor = getStatusColor(status);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TicketDetailScreen(ticketId: ticketId),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [
              Colors.cyan.shade50,
              Colors.blue.shade50,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔹 Top Row (Ticket No + Status Badge)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ticketNo,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    status.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                )
              ],
            ),

            const SizedBox(height: 8),

            /// 🔹 Product Name
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            /// 🔹 Problem
            Text(
              problem,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 10),

            /// 🔹 Bottom Row (Time + SLA Badge)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  timeAgo(updatedTime),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                
              ],
            )
          ],
        ),
      ),
    );
  }
}
String timeAgo(String dateString) {
  if (dateString.isEmpty) return "";

  try {
    final format = DateFormat("dd MMM yyyy, hh:mm a");
    final date = format.parse(dateString, true).toLocal();

    final difference = DateTime.now().difference(date);

    if (difference.inSeconds < 60) {
      return "Just now";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes} min ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours} hrs ago";
    } else {
      return "${difference.inDays} days ago";
    }
  } catch (e) {
    print("Date Parse Error: $e");
    return dateString; // fallback
  }
}

Color getStatusColor(String status) {
  switch (status.toLowerCase()) {
    case "open":
      return Colors.orange;
    case "assigned":
      return Colors.blue;
    case "in progress":
      return Colors.purple;
    case "closed":
      return Colors.green;
    default:
      return Colors.grey;
  }
}