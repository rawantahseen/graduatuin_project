import 'package:flutter/material.dart';
import 'package:smart_service_finder/services/api_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final api = ApiService();
  List orders = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  void fetchOrders() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final data = await api.getRequest("orders/user/${user.uid}");
      setState(() {
        orders = data;
        loading = false;
      });
    } catch (e) {
      print("Error fetching orders: $e");
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Orders")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : orders.isEmpty
          ? const Center(child: Text("No orders found"))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (_, index) {
                final o = orders[index];
                return ListTile(
                  title: Text(o["service_name"] ?? "Unknown Service"),
                  subtitle: Text("Status: ${o["status"]}"),
                );
              },
            ),
    );
  }
}
