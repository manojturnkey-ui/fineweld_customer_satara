import 'package:flutter/material.dart';

import 'dashboard/dashboard.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late Map<String, dynamic> productData;
  late Map<String, dynamic> warrantyData;

  final List<Map<String, dynamic>> serviceHistory = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    productData = widget.product;

    DateTime? start = productData['warranty_start'] != null
        ? DateTime.parse(productData['warranty_start'])
        : null;

    DateTime? end = productData['warranty_end'] != null
        ? DateTime.parse(productData['warranty_end'])
        : null;

    int totalDays = start != null && end != null
        ? end.difference(start).inDays
        : 1;

    int daysRemaining = end != null ? end.difference(DateTime.now()).inDays : 0;

    warrantyData = {
      'startDate': productData['warranty_start'] ?? '-',
      'endDate': productData['warranty_end'] ?? '-',
      'daysRemaining': daysRemaining > 0 ? daysRemaining : 0,
      'totalDays': totalDays > 0 ? totalDays : 1,
    };
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final daysRemaining = warrantyData['daysRemaining'] as int;
    final totalDays = warrantyData['totalDays'] as int;
    final progress = daysRemaining / totalDays;
    final isExpiringSoon = daysRemaining <= 90;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildProductInfoCard(),
                    const SizedBox(height: 16),
                    _buildWarrantyCard(progress, isExpiringSoon),
                    const SizedBox(height: 16),
                    _buildTabSection(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            _buildQuickActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios_new, size: 18),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              'Product Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductInfoCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A2332), Color(0xFF2A3542)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            child: productData['product_image'] != null
                ? Image.network(
                    "https://fineweilds.turnkeyinfotech.live/${productData['product_image']}",
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  )
                : Container(
                    height: 160,
                    color: Colors.white.withOpacity(0.1),
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  productData['product_name'] ?? '',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  productData['model_number'] ?? '',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 20),
                _infoRow("Serial Number", productData['serial_number'] ?? '-'),
                _infoRow(
                  "Purchase Date",
                  productData['purchase_order_date'] ?? '-',
                ),
                _infoRow(
                  "Installation Date",
                  productData['installation_date'] ?? '-',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        "$label: $value",
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  Widget _buildWarrantyCard(double progress, bool isExpiringSoon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Warranty Coverage",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text("Start: ${warrantyData['startDate']}"),
          Text("End: ${warrantyData['endDate']}"),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            color: isExpiringSoon ? Colors.orange : const Color(0xFF4CAF50),
          ),
          const SizedBox(height: 8),
          Text("${warrantyData['daysRemaining']} days remaining"),
        ],
      ),
    );
  }

  Widget _buildTabSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: const Color(0xFF5CABD3),
            tabs: const [
              Tab(text: "Service History"),
              Tab(text: "Specifications"),
            ],
          ),
          SizedBox(
            height: 200,
            child: TabBarView(
              controller: _tabController,
              children: [
                const Center(child: Text("No Service History")),
                const Center(child: Text("Specifications Coming Soon")),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF5CABD3), Color(0xFF4A9BC6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF5CABD3).withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: () {
  Navigator.pop(context); // Close product detail

  DashboardScreen.dashboardKey.currentState
      ?.switchToTicketTab();
},



            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              shadowColor: Colors.transparent,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.confirmation_number_outlined, size: 20),
                SizedBox(width: 10),
                Text(
                  "Create Ticket",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
