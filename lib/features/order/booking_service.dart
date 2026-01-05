import 'package:flutter/material.dart';
import 'package:smart_service_finder/services/api_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingService {
  final ApiService api = ApiService();

  Future<void> bookService({
    required BuildContext context,
    required int providerId,
    required int serviceId,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _showDialog(context, "Error", "User not logged in.");
      return;
    }

    final body = {
      "userId": user.uid,
      "providerId": providerId,
      "serviceId": serviceId,
      "status": "PENDING",
    };

    try {
      await api.postRequest("orders/book", body);
      _showDialog(context, "Success", "Booking completed successfully!");
    } catch (e) {
      _showDialog(context, "Error", "Booking failed. Please try again.");
      print("Booking error: $e");
    }
  }

  void _showDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
