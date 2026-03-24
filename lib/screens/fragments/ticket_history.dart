import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../ticket_detail.dart';
import '../product_detail.dart';

void main() {
  runApp(const ServiceHistoryApp());
}

class ServiceHistoryApp extends StatelessWidget {
  const ServiceHistoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Service History',
      theme: ThemeData(
        primaryColor: const Color(0xFF5CABD3),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        colorScheme: ColorScheme.light(
          primary: const Color(0xFF5CABD3),
          secondary: const Color(0xFF4A9BC6),
        ),
      ),
      home: const ServiceHistoryScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ServiceHistoryScreen extends StatefulWidget {
  const ServiceHistoryScreen({super.key});

  @override
  State<ServiceHistoryScreen> createState() => _ServiceHistoryScreenState();
}

class _ServiceHistoryScreenState extends State<ServiceHistoryScreen> {
  bool _showMachines = true;
  final TextEditingController _searchController = TextEditingController();

  final List<MachineModel> _machines = [
    MachineModel(
      name: 'ArcMaster Pro 2',
      modelNumber: 'Model #482-99B',
      status: MachineStatus.ok,
      imageUrl: 'https://via.placeholder.com/120x90/5CABD3/FFFFFF?text=ArcMaster',
    ),
    MachineModel(
      name: 'WeldRight 500',
      modelNumber: 'Model #WR-500-C',
      status: MachineStatus.maintenanceDue,
      imageUrl: 'https://via.placeholder.com/120x90/4A9BC6/FFFFFF?text=WeldRight',
    ),
    MachineModel(
      name: 'PlasmaCut Z-10',
      modelNumber: 'Model #PCZ-10-A',
      status: MachineStatus.ok,
      imageUrl: 'https://via.placeholder.com/120x90/5CABD3/FFFFFF?text=PlasmaCut',
    ),
    MachineModel(
      name: 'ForgeMaster X1',
      modelNumber: 'Model #FMX1-2023',
      status: MachineStatus.serviceRequired,
      imageUrl: 'https://via.placeholder.com/120x90/4A9BC6/FFFFFF?text=ForgeMaster',
    ),
  ];

  final List<TicketModel> _tickets = [
    TicketModel(
      id: 'FW-78901',
      title: 'ArcMaster 3000 Repair',
      machine: 'ArcMaster 3000',
      date: 'Updated Today, 10:30 AM',
      status: TicketStatus.inProgress,
      technician: 'John Smith',
      priority: TicketPriority.high,
      description: 'Power supply unit replacement required. Customer reported intermittent power failures during operation.',
    ),
    TicketModel(
      id: 'FW-78845',
      title: 'WeldRight 500 Maintenance',
      machine: 'WeldRight 500',
      date: 'Updated Yesterday, 3:15 PM',
      status: TicketStatus.pending,
      technician: 'Sarah Johnson',
      priority: TicketPriority.medium,
      description: 'Scheduled annual maintenance and calibration. Gas flow sensor needs inspection.',
    ),
    TicketModel(
      id: 'FW-78712',
      title: 'PlasmaCut Z-10 Inspection',
      machine: 'PlasmaCut Z-10',
      date: 'Completed Jan 25, 2026',
      status: TicketStatus.resolved,
      technician: 'Mike Davis',
      priority: TicketPriority.low,
      description: 'Routine inspection completed. All components functioning within specifications.',
    ),
    TicketModel(
      id: 'FW-78623',
      title: 'ForgeMaster X1 Emergency Service',
      machine: 'ForgeMaster X1',
      date: 'Updated 2 days ago',
      status: TicketStatus.inProgress,
      technician: 'Emily Chen',
      priority: TicketPriority.urgent,
      description: 'Hydraulic system pressure loss. Emergency service dispatched. Replacement parts ordered.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Color(0xFFF8F9FA),
      statusBarIconBrightness: Brightness.dark,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),      
      body: Column(
        children: [
          // Tab Selector
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF1F3F5),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  Expanded(
                    child: _TabButton(
                      label: 'Products',
                      icon: Icons.inventory_2_outlined,
                      isSelected: _showMachines,
                      onTap: () => setState(() => _showMachines = true),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _TabButton(
                      label: 'Ticket Log',
                      icon: Icons.receipt_long_outlined,
                      isSelected: !_showMachines,
                      onTap: () => setState(() => _showMachines = false),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search Bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF5CABD3).withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: TextField(
                      controller: _searchController,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF1A2332),
                      ),
                      decoration: InputDecoration(
                        hintText: _showMachines
                            ? 'Search products...'
                            : 'Search tickets...',
                        hintStyle: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Color(0xFF5CABD3),
                          size: 20,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF5CABD3), Color(0xFF4A9BC6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF5CABD3).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.tune, color: Colors.white, size: 20),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: _showMachines
                ? _MachinesList(machines: _machines)
                : _TicketsList(tickets: _tickets),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF5CABD3), Color(0xFF4A9BC6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF5CABD3).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : const Color(0xFF6B7280),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF6B7280),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MachinesList extends StatelessWidget {
  final List<MachineModel> machines;

  const _MachinesList({required this.machines});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: machines.length,
      itemBuilder: (context, index) {
        return _MachineCard(machine: machines[index]);
      },
    );
  }
}

class _MachineCard extends StatelessWidget {
  final MachineModel machine;

  const _MachineCard({required this.machine});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ProductDetailScreen(
        product: {
          'product_name': machine.name,
          'model_number': machine.modelNumber,
          'serial_number': machine.modelNumber,
          'product_image': machine.imageUrl,
          'warranty_start': null,
          'warranty_end': null,
        },
      ),
    ),
  );
},

      child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF5CABD3).withOpacity(0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5CABD3).withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            // Machine Image
            Container(
              width: 90,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF5CABD3).withOpacity(0.1),
                    const Color(0xFF5CABD3).withOpacity(0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: const Color(0xFF5CABD3).withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  machine.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(
                      Icons.construction,
                      size: 32,
                      color: Color(0xFF5CABD3),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // Machine Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    machine.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A2332),
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    machine.modelNumber,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _StatusBadge(status: machine.status),
                ],
              ),
            ),

            // Arrow Icon
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF5CABD3).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Color(0xFF5CABD3),
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final MachineStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    IconData icon;
    String label;

    switch (status) {
      case MachineStatus.ok:
        backgroundColor = const Color(0xFFD1F4E0);
        textColor = const Color(0xFF0D9F4C);
        icon = Icons.check_circle;
        label = 'OK';
        break;
      case MachineStatus.maintenanceDue:
        backgroundColor = const Color(0xFFFFE8CC);
        textColor = const Color(0xFFD97706);
        icon = Icons.schedule;
        label = 'Maintenance Due';
        break;
      case MachineStatus.serviceRequired:
        backgroundColor = const Color(0xFFFFD6D6);
        textColor = const Color(0xFFDC2626);
        icon = Icons.warning;
        label = 'Service Required';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketsList extends StatelessWidget {
  final List<TicketModel> tickets;

  const _TicketsList({required this.tickets});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        return _TicketCard(ticket: tickets[index]);
      },
    );
  }
}

class _TicketCard extends StatelessWidget {
  final TicketModel ticket;

  const _TicketCard({required this.ticket});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TicketDetailScreen(ticketId: ticket.id),
          ),
        );
      },
      child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: ticket.status.color.withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: ticket.status.color.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  ticket.status.color.withOpacity(0.15),
                  ticket.status.color.withOpacity(0.08),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: ticket.status.color.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '#${ticket.id}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: ticket.status.color,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          _PriorityBadge(priority: ticket.priority),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        ticket.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A2332),
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [ticket.status.color, ticket.status.color.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: ticket.status.color.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    ticket.status.label.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Machine & Technician
                Row(
                  children: [
                    Expanded(
                      child: _InfoRow(
                        icon: Icons.construction_outlined,
                        text: ticket.machine,
                        color: const Color(0xFF5CABD3),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                _InfoRow(
                  icon: Icons.person_outline,
                  text: ticket.technician,
                  color: Colors.grey[600]!,
                ),

                const SizedBox(height: 8),

                _InfoRow(
                  icon: Icons.access_time_outlined,
                  text: ticket.date,
                  color: Colors.grey[600]!,
                ),

                const SizedBox(height: 12),

                Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.grey.shade200,
                        Colors.grey.shade300,
                        Colors.grey.shade200,
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Description
                Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  ticket.description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 12),

                // Action Button
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          ticket.status.color,
                          ticket.status.color.withOpacity(0.8),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: ticket.status.color.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'View Details',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(Icons.arrow_forward, size: 16),
                        ],
                      ),
                    ),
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

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _InfoRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1A2332),
            ),
          ),
        ),
      ],
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final TicketPriority priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;
    String label;

    switch (priority) {
      case TicketPriority.low:
        color = Colors.grey;
        icon = Icons.flag_outlined;
        label = 'Low';
        break;
      case TicketPriority.medium:
        color = const Color(0xFF5CABD3);
        icon = Icons.flag;
        label = 'Medium';
        break;
      case TicketPriority.high:
        color = Colors.orange;
        icon = Icons.flag;
        label = 'High';
        break;
      case TicketPriority.urgent:
        color = Colors.red;
        icon = Icons.flag;
        label = 'Urgent';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

// Models
class MachineModel {
  final String name;
  final String modelNumber;
  final MachineStatus status;
  final String imageUrl;

  MachineModel({
    required this.name,
    required this.modelNumber,
    required this.status,
    required this.imageUrl,
  });
}

enum MachineStatus { ok, maintenanceDue, serviceRequired }

class TicketModel {
  final String id;
  final String title;
  final String machine;
  final String date;
  final TicketStatus status;
  final String technician;
  final TicketPriority priority;
  final String description;

  TicketModel({
    required this.id,
    required this.title,
    required this.machine,
    required this.date,
    required this.status,
    required this.technician,
    required this.priority,
    required this.description,
  });
}

enum TicketStatus { pending, inProgress, resolved }

extension TicketStatusExtension on TicketStatus {
  String get label {
    switch (this) {
      case TicketStatus.pending:
        return 'Pending';
      case TicketStatus.inProgress:
        return 'In Progress';
      case TicketStatus.resolved:
        return 'Resolved';
    }
  }

  Color get color {
    switch (this) {
      case TicketStatus.pending:
        return const Color(0xFFD97706);
      case TicketStatus.inProgress:
        return const Color(0xFF5CABD3);
      case TicketStatus.resolved:
        return const Color(0xFF0D9F4C);
    }
  }
}

enum TicketPriority { low, medium, high, urgent }