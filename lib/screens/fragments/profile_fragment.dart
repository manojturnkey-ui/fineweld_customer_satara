import 'package:flutter/material.dart';

void main() {
  runApp(const CompanyProfileApp());
}

class CompanyProfileApp extends StatelessWidget {
  const CompanyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Company Profile',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const CompanyProfileView(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CompanyProfileView extends StatelessWidget {
  const CompanyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A2332)),
          onPressed: () {},
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFF1A2332),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Color(0xFF0D7A7A)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            _ProfileHeader(),
            
            const SizedBox(height: 16),
            
            // Company Information
            _SectionCard(
              title: 'Company Information',
              icon: Icons.business,
              children: [
                _InfoRow(label: 'Company Name', value: 'TechnoWeld Industries Pvt Ltd'),
                _InfoRow(label: 'Company Address', value: '123 Industrial Area, Sector 5, Nagpur, Maharashtra - 440001'),
                _InfoRow(label: 'Company Type', value: 'Private Limited'),
                _InfoRow(label: 'Vendor Type', value: 'Manufacturer & Supplier'),
                _InfoRow(label: 'Date of Incorporation', value: 'March 15, 2018'),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Legal Information
            _SectionCard(
              title: 'Legal & Tax Information',
              icon: Icons.gavel,
              children: [
                _InfoRow(label: 'Company PAN', value: 'AABCT1234C'),
                _InfoRow(label: 'Company GST', value: '27AABCT1234C1Z5'),
                _InfoRow(label: 'Company TAN', value: 'NGPT12345E'),
                _InfoRow(label: 'Company MSME No', value: 'UDYAM-MH-27-0012345'),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Primary Contact Person
            _SectionCard(
              title: 'Primary Contact Person',
              icon: Icons.person,
              children: [
                _InfoRow(label: 'Name', value: 'Rajesh Kumar Sharma'),
                _InfoRow(label: 'Email ID', value: 'rajesh.sharma@technoweld.com'),
                _InfoRow(label: 'Mobile No', value: '+91 98765 43210'),
                _InfoRow(label: 'Date of Birth', value: 'January 15, 1980'),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Secondary Contact Person
            _SectionCard(
              title: 'Secondary Contact Person',
              icon: Icons.person_outline,
              children: [
                _InfoRow(label: 'Name', value: 'Priya Deshmukh'),
                _InfoRow(label: 'Email ID', value: 'priya.deshmukh@technoweld.com'),
                _InfoRow(label: 'Mobile No', value: '+91 98765 43211'),
                _InfoRow(label: 'Date of Birth', value: 'June 22, 1985'),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Communication
            _SectionCard(
              title: 'Communication',
              icon: Icons.chat,
              children: [
                _InfoRow(label: 'WhatsApp No', value: '+91 98765 43210'),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Bank Details
            _SectionCard(
              title: 'Bank Details',
              icon: Icons.account_balance,
              children: [
                _InfoRow(label: 'Bank Name', value: 'State Bank of India'),
                _InfoRow(label: 'Bank Branch', value: 'Dharampeth, Nagpur'),
                _InfoRow(label: 'Bank A/c No', value: '12345678901234'),
                _InfoRow(label: 'IFSC Code', value: 'SBIN0001234'),
                _InfoRow(label: 'MICR Code', value: '440002012'),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Documents
            _DocumentsSection(),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Company Logo/Icon
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0D7A7A), Color(0xFF4DD0E1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0D7A7A).withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.business,
              size: 50,
              color: Colors.white,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Company Name
          const Text(
            'TechnoWeld Industries',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A2332),
            ),
          ),
          
          const SizedBox(height: 6),
          
          // Company Type Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF0D7A7A).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Verified Vendor',
              style: TextStyle(
                color: Color(0xFF0D7A7A),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D7A7A).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: const Color(0xFF0D7A7A),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A2332),
                  ),
                ),
              ],
            ),
          ),
          
          // Section Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A2332),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentsSection extends StatelessWidget {
  final List<DocumentModel> documents = [
    DocumentModel(
      name: 'PAN Card',
      icon: Icons.credit_card,
      status: DocumentStatus.verified,
      uploadedDate: 'Jan 15, 2024',
    ),
    DocumentModel(
      name: 'TAN Certificate',
      icon: Icons.description,
      status: DocumentStatus.verified,
      uploadedDate: 'Jan 15, 2024',
    ),
    DocumentModel(
      name: 'GST Certificate',
      icon: Icons.receipt_long,
      status: DocumentStatus.verified,
      uploadedDate: 'Jan 15, 2024',
    ),
    DocumentModel(
      name: 'MSME Certificate',
      icon: Icons.business_center,
      status: DocumentStatus.verified,
      uploadedDate: 'Jan 15, 2024',
    ),
    DocumentModel(
      name: 'Cancelled Cheque',
      icon: Icons.account_balance_wallet,
      status: DocumentStatus.verified,
      uploadedDate: 'Jan 15, 2024',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D7A7A).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.folder_open,
                    size: 20,
                    color: Color(0xFF0D7A7A),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Documents',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A2332),
                  ),
                ),
                const Spacer(),
                Text(
                  '${documents.length} files',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          
          // Documents List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: documents.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return _DocumentCard(document: documents[index]);
            },
          ),
        ],
      ),
    );
  }
}

class _DocumentCard extends StatelessWidget {
  final DocumentModel document;

  const _DocumentCard({required this.document});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: document.status == DocumentStatus.verified
              ? const Color(0xFF0D9F4C).withOpacity(0.3)
              : Colors.grey.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          // Document Icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: document.status == DocumentStatus.verified
                  ? const Color(0xFF0D9F4C).withOpacity(0.1)
                  : Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              document.icon,
              size: 24,
              color: document.status == DocumentStatus.verified
                  ? const Color(0xFF0D9F4C)
                  : Colors.grey[600],
            ),
          ),
          
          const SizedBox(width: 14),
          
          // Document Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  document.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A2332),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Uploaded on ${document.uploadedDate}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          
          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: document.status == DocumentStatus.verified
                  ? const Color(0xFFD1F4E0)
                  : Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  document.status == DocumentStatus.verified
                      ? Icons.check_circle
                      : Icons.pending,
                  size: 14,
                  color: document.status == DocumentStatus.verified
                      ? const Color(0xFF0D9F4C)
                      : Colors.orange,
                ),
                const SizedBox(width: 4),
                Text(
                  document.status == DocumentStatus.verified
                      ? 'Verified'
                      : 'Pending',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: document.status == DocumentStatus.verified
                        ? const Color(0xFF0D9F4C)
                        : Colors.orange,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(width: 8),
          
          // View Button
          IconButton(
            icon: const Icon(Icons.remove_red_eye_outlined, size: 20),
            color: const Color(0xFF0D7A7A),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

// Models
class DocumentModel {
  final String name;
  final IconData icon;
  final DocumentStatus status;
  final String uploadedDate;

  DocumentModel({
    required this.name,
    required this.icon,
    required this.status,
    required this.uploadedDate,
  });
}

enum DocumentStatus { verified, pending }