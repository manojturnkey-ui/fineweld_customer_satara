

class ApiConfig {
  // 🔹 Change only this when server changes
  static const String baseUrl = "https://fw.turnkeyinfotech.live/api";

  /* ================= TICKETS ================= */

  static const String tickets = "$baseUrl/tickets";
  static const String createTicket = "$baseUrl/tickets";
  static const String updateTicket = "$baseUrl/tickets"; // + /{id}
  static const String ticketDetails = "$baseUrl/tickets"; // + /{id}
  static const String sendOtp = "$baseUrl/auth/send-otp";
  static const String verifyOtp = "$baseUrl/auth/verify-otp";
  static const String saveCustomerToken = "$baseUrl/auth/save-customer-token";
  static const String myProducts = "$baseUrl/products/my-products";
  static const String myTickets = "$baseUrl/tickets/my-tickets";

  /* ================= MASTER DATA ================= */
  static String masters(String type) {
    return "$baseUrl/tickets/masters/$type";
  }  
}

