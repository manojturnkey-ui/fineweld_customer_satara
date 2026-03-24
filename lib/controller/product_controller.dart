import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api.dart';

class ProductController {
  /// Fetch products for logged-in customer
  static Future<List<dynamic>> myProducts(int partyId) async {
    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/products/my-products/$partyId"),
      headers: {"Accept": "application/json"},
    );

    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return decoded['data'] ?? [];
    } else {
      return [];
    }
  }
}
