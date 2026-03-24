import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../core/api.dart';

class TicketController {
  /* ================= MASTER LIST ================= */
  static Future<List<dynamic>> fetchMasters(String type) async {
  final response = await http.get(
    Uri.parse(ApiConfig.masters(type)),
    headers: {
      "Accept": "application/json",
    },
  );

  if (response.statusCode == 200) {
    return json.decode(response.body); // ✅ DIRECT LIST
  } else {
    throw Exception("Failed to load $type");
  }
}

  /* ================= TICKETS ================= */

  // Get all tickets
  static Future<List<dynamic>> fetchTickets() async {
    final response = await http.get(
      Uri.parse(ApiConfig.tickets),
      headers: {
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return decoded['data'] ?? [];
    } else {
      throw Exception("Failed to load tickets");
    }
  }

  // Get single ticket
  static Future<Map<String, dynamic>> fetchTicketDetails(int id) async {
    final response = await http.get(
      Uri.parse("${ApiConfig.tickets}/$id"),
      headers: {
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return decoded['data'] ?? {};
    } else {
      throw Exception("Failed to load ticket details");
    }
  }

  /* ================= CREATE TICKET (WITH IMAGES) ================= */

 static Future<bool> createTicket(
    Map<String, dynamic> data,
    List<XFile> images,
) async {

  var request = http.MultipartRequest(
    'POST',
    Uri.parse(ApiConfig.createTicket),
  );

  // Add text fields
  data.forEach((key, value) {
    request.fields[key] = value.toString();
  });

  // Add images
  print("IMAGE COUNT: ${images.length}");
  for (var image in images) {
    print("IMAGE PATH: ${image.path}");
    request.files.add(
      await http.MultipartFile.fromPath(
        'images[]',
        image.path,
      ),
    );
  }

  var streamedResponse = await request.send();
  var response = await http.Response.fromStream(streamedResponse);

  print("STATUS CODE: ${response.statusCode}");
  print("BODY: ${response.body}");

  if (response.statusCode == 200 || response.statusCode == 201) {
    final decoded = jsonDecode(response.body);
    return decoded['status'] == true;
  }

  return false;
}
  /* ================= UPDATE TICKET ================= */

  static Future<bool> updateTicket(
      int id, Map<String, dynamic> data) async {

    final response = await http.put(
      Uri.parse("${ApiConfig.tickets}/$id"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
      body: jsonEncode(data),   // ✅ FIXED
    );

    return response.statusCode == 200;
  }

  static Future<List<dynamic>> myActiveTickets(int partyId) async {
  final response = await http.post(
    Uri.parse(ApiConfig.myTickets),
    headers: {
      "Accept": "application/json",
    },
    body: {
      "party_id": partyId.toString(),
    },
  );

  if (response.statusCode == 200) {
    final decoded = jsonDecode(response.body);
    return decoded['data'] ?? [];
  } else {
    throw Exception("Failed to load my tickets");
  }
}

static Future<Map<String, dynamic>?> getTicketDetail(String id) async {
  try {
    final response = await http.get(
      Uri.parse("${ApiConfig.ticketDetails}/$id"),
      headers: {
        "Accept": "application/json",
      },
    );

    print("Status Code: ${response.statusCode}");
    print("Body: ${response.body}");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      // Your API returns direct object, not wrapped
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      return null;
    } else {
      return null;
    }
  } catch (e) {
    print("Exception: $e");
    return null;
  }
}
}
