import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import '../../order/booking_service.dart';

class ServiceProvidersScreen extends StatefulWidget {
  final int serviceId;
  final String serviceName;

  const ServiceProvidersScreen({
    super.key,
    required this.serviceId,
    required this.serviceName,
  });

  @override
  State<ServiceProvidersScreen> createState() => _ServiceProvidersScreenState();
}

class _ServiceProvidersScreenState extends State<ServiceProvidersScreen> {
  final api = ApiService();
  List providers = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchProviders();
  }

  void fetchProviders() async {
    try {
      var data = await api.getRequest(
        'Categories/${widget.serviceId}/providers',
      );
      print("Fetched providers: $data"); // debug
      if (!mounted) return;
      setState(() {
        providers = data;
        loading = false;
      });
    } catch (e) {
      print("Error loading providers: $e");
      if (!mounted) return;
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.serviceName)),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : providers.isEmpty
          ? const Center(child: Text("No providers found"))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 9,
                childAspectRatio: 0.80,
              ),
              itemCount: providers.length,
              itemBuilder: (context, index) {
                final p = providers[index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          p["provider_name"] ?? "Unknown",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              (p["rating"] as num?)?.toStringAsFixed(1) ??
                                  "N/A",
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Location: ${p["location"] ?? "N/A"}",
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          "Price: ${p["pricePhr"] ?? "N/A"} EGP/hr",
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          "Phone: ${p["phone"] ?? "N/A"}",
                          style: const TextStyle(fontSize: 14),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              BookingService().bookService(
                                context: context,
                                providerId: p["provider_id"],
                                serviceId: widget.serviceId,
                              );
                            },
                            child: Text("Book"),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
