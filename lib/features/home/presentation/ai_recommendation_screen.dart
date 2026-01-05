import 'package:flutter/material.dart';
import 'package:smart_service_finder/core/theme/app_colors.dart';
import '../../../services/ai.dart';

class RecommenderScreen extends StatefulWidget {
  const RecommenderScreen({super.key});

  @override
  State<RecommenderScreen> createState() => _RecommenderScreenState();
}

class _RecommenderScreenState extends State<RecommenderScreen> {
  final ApiService api = ApiService();

  String? selectedService;
  String? selectedLocation;

  final TextEditingController minCtrl = TextEditingController();
  final TextEditingController maxCtrl = TextEditingController();

  bool loading = false;
  Map<String, dynamic>? result;

  final List<String> servicesList = [
    "Plumber",
    "Electrician",
    "Carpenter",
    "Appliance Repair",
    "AC Maintenance",
  ];

  final List<String> locationsList = ["Mansoura", "New Damietta", "Mit Ghamr"];

  Future<void> fetchRecommendation() async {
    if (selectedService == null || selectedLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please choose service & location")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final response = await api.getRecommendation(
        serviceName: selectedService!,
        location: selectedLocation!,
        minPrice: double.parse(minCtrl.text),
        maxPrice: double.parse(maxCtrl.text),
      );

      setState(() => result = response);
    } catch (e) {
      setState(() => result = {"error": e.toString()});
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text(
          "Smart Technician Finder",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,

        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            // FORM CONTAINER (Glass-like)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // SERVICE DROPDOWN
                  _buildDropdown(
                    label: "Service",
                    value: selectedService,
                    items: servicesList,
                    onChanged: (v) {
                      setState(() => selectedService = v);
                    },
                  ),

                  const SizedBox(height: 15),

                  // LOCATION DROPDOWN
                  _buildDropdown(
                    label: "Location",
                    value: selectedLocation,
                    items: locationsList,
                    onChanged: (v) {
                      setState(() => selectedLocation = v);
                    },
                  ),

                  const SizedBox(height: 15),

                  // MIN PRICE
                  _buildTextField(controller: minCtrl, label: "Min Price"),
                  const SizedBox(height: 15),

                  // MAX PRICE
                  _buildTextField(controller: maxCtrl, label: "Max Price"),

                  const SizedBox(height: 25),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: fetchRecommendation,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        elevation: 3,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        "Get Recommendation",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // RESULT SECTION
            loading
                ? const CircularProgressIndicator()
                : result != null
                ? AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey.shade50,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Text(
                      result.toString(),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }

  // ------------------------ COMPONENTS ------------------------

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
      value: value,
      items: items
          .map((x) => DropdownMenuItem(value: x, child: Text(x)))
          .toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
