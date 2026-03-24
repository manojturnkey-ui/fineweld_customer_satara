import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../controller/product_controller.dart';
import '../controller/ticket_controller.dart';

void main() {
  runApp(const CreateTicketApp());
}

class CreateTicketApp extends StatelessWidget {
  const CreateTicketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Create Ticket',
      theme: ThemeData(
        primaryColor: const Color(0xFF5CABD3),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF5CABD3),
          secondary: Color(0xFF4A9BC6),
        ),
      ),
      home: const CreateTicketScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final ImagePicker _picker = ImagePicker();
  List<XFile> _ticketImages = [];

  String? productValue;
  String? serviceTypeValue;
  String? priorityValue;

  List<dynamic> productList = [];
  List<dynamic> serviceTypes = [];
  List<dynamic> priorities = [];
  List<dynamic> products = [];
  int? partyId;

  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFF8F9FA),
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    loadInitialData();
  }

  Future<void> loadInitialData() async {
    final prefs = await SharedPreferences.getInstance();
    partyId = prefs.getInt('party_id');

    if (partyId != null) {
      products = await ProductController.myProducts(partyId!);
    }

    serviceTypes = await TicketController.fetchMasters("service_type");
    priorities = await TicketController.fetchMasters("priority");

    setState(() {});
  }

  Future<void> _pickImages() async {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Gallery"),
                onTap: () async {
                  Navigator.pop(context);
                  final images = await _picker.pickMultiImage();
                  setState(() {
                    _ticketImages.addAll(images);
                  });
                                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Camera"),
                onTap: () async {
                  Navigator.pop(context);
                  final image = await _picker.pickImage(
                    source: ImageSource.camera,
                  );
                  if (image != null) {
                    setState(() {
                      _ticketImages.add(image);
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _removeImage(int index) {
    setState(() {
      _ticketImages.removeAt(index);
    });
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              color == Colors.red ? Icons.error_outline : Icons.check_circle,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> _createTicket() async {
    if (productValue == null ||
        serviceTypeValue == null ||
        priorityValue == null ||
        _subjectController.text.isEmpty ||
        _descriptionController.text.isEmpty) {
      _showSnackBar('Please fill all fields', Colors.red);
      return;
    }

   Map<String, dynamic> data = {
  "party_id": partyId,
  "product_id": int.parse(productValue!),
  "problem": _subjectController.text,
  "problem_description": _descriptionController.text,
  "service_type_id": int.parse(serviceTypeValue!),
  "priority_id": int.parse(priorityValue!),
};



   bool success = await TicketController.createTicket(
  data,
  _ticketImages,
);


    if (success) {
      _showSnackBar('Ticket created successfully!', Colors.green);
    } else {
      _showSnackBar('Failed to create ticket', Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Create Service Ticket',
          style: TextStyle(
            color: Color(0xFF1A2332),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF5CABD3).withOpacity(0.1),
                    const Color(0xFF5CABD3).withOpacity(0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF5CABD3).withOpacity(0.2),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF5CABD3), Color(0xFF4A9BC6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.info_outline,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Need Help?',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A2332),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Fill in the details below to create a service ticket',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6B7280),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Product Dropdown
            _buildSectionLabel('Product', Icons.inventory_2_outlined),
            const SizedBox(height: 10),
            _buildDropdownField(
              value: productValue,
              hint: 'Select your product',
              items: products.map((product) {
                return DropdownMenuItem<String>(
                  value: product['id'].toString(), // value = product id
                  child: Text(
                    product['product_name'] ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1A2332),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() => productValue = value);
              },
            ),

            const SizedBox(height: 20),

            // Subject/Issue Title
            _buildSectionLabel('Subject / Issue Title', Icons.title),
            const SizedBox(height: 10),
            _buildTextField(
              controller: _subjectController,
              hint: 'Enter a brief title for the issue',
              maxLines: 2,
            ),

            const SizedBox(height: 20),
            _buildSectionLabel('Service Type', Icons.build),
            const SizedBox(height: 10),
            // Service Type
            _buildDropdownField(
              value: serviceTypeValue,
              hint: 'Select service type',
              items: serviceTypes.map<DropdownMenuItem<String>>((type) {
                return DropdownMenuItem<String>(
                  value: type['id'].toString(), // ✅ use id
                  child: Text(
                    type['name'] ?? '', // ✅ use name
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1A2332),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),

              onChanged: (value) {
                setState(() => serviceTypeValue = value);
              },
            ),

            const SizedBox(height: 20),

            // Priority
            _buildSectionLabel('Priority Level', Icons.priority_high),
            const SizedBox(height: 10),
            _buildDropdownField(
              value: priorityValue,
              hint: 'Select priority level',
              items: priorities.map<DropdownMenuItem<String>>((priority) {
                return DropdownMenuItem<String>(
                  value: priority['id'].toString(),
                  child: Text(
                    priority['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1A2332),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),

              onChanged: (value) {
                setState(() => priorityValue = value);
              },
            ),

            const SizedBox(height: 20),

            // Detailed Description
            _buildSectionLabel(
              'Detailed Description',
              Icons.description_outlined,
            ),
            const SizedBox(height: 10),
            _buildTextField(
              controller: _descriptionController,
              hint: 'Describe the issue in detail...',
              maxLines: 6,
              maxLength: 2000,
            ),

            const SizedBox(height: 20),

            // Add Photos Section
            _buildSectionLabel(
              'Add Photos',
              Icons.add_photo_alternate_outlined,
            ),
            const SizedBox(height: 4),
            Text(
              'Upload up to 6 images (optional)',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            const SizedBox(height: 10),
            _buildPhotoSection(),

            const SizedBox(height: 32),

            // Submit Button
            _buildSubmitButton(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF5CABD3)),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A2332),
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String? value,
    required String hint,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF5CABD3).withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5CABD3).withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
        dropdownColor: Colors.white,
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: Color(0xFF5CABD3),
        ),
        style: const TextStyle(fontSize: 14, color: Color(0xFF1A2332)),
        items: items,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    int? maxLength,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF5CABD3).withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5CABD3).withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        maxLength: maxLength,
        style: const TextStyle(fontSize: 14, color: Color(0xFF1A2332)),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          counterStyle: TextStyle(fontSize: 11, color: Colors.grey[500]),
        ),
      ),
    );
  }

  Widget _buildPhotoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF5CABD3).withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5CABD3).withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: _ticketImages.isEmpty
          ? GestureDetector(
              onTap: _pickImages,
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF5CABD3).withOpacity(0.1),
                      const Color(0xFF5CABD3).withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFF5CABD3).withOpacity(0.3),
                    width: 2,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF5CABD3).withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 32,
                        color: Color(0xFF5CABD3),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Tap to add photos',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF5CABD3),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'JPG, PNG • Max 6 images',
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
            )
          : GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemCount: _ticketImages.length < 6
                  ? _ticketImages.length + 1
                  : _ticketImages.length,
              itemBuilder: (context, index) {
                if (index == _ticketImages.length && _ticketImages.length < 6) {
                  return GestureDetector(
                    onTap: _pickImages,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF5CABD3).withOpacity(0.1),
                            const Color(0xFF5CABD3).withOpacity(0.05),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF5CABD3).withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Color(0xFF5CABD3),
                        size: 32,
                      ),
                    ),
                  );
                }
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF5CABD3).withOpacity(0.2),
                          width: 1.5,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          File(_ticketImages[index].path),
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: () => _removeImage(index),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.red, Colors.redAccent],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.red.withOpacity(0.4),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF5CABD3), Color(0xFF4A9BC6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5CABD3).withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _createTicket,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 22),
            SizedBox(width: 10),
            Text(
              'Create Ticket',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
