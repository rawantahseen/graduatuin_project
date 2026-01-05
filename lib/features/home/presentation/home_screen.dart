import 'package:flutter/material.dart';
import '../../../core/theme/assests.dart';
import '../../../core/widgets/custom_bottom_nav.dart';
import '../../../core/theme/app_colors.dart';
import '../../../services/api_service.dart';
import '../widgets/banner_card.dart';
import '../widgets/popular_service_card.dart';
import '../widgets/service_provider_card.dart';
import '../../../models/popular_service.dart';
import 'ServiceProvidersScreen.dart';
import 'ai_recommendation_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final api = ApiService();

  List providers = []; // Will store backend data
  bool loading = true; // For loading spinner

  final List<PopularService> popularServices = [
    PopularService(id: 1, title: 'Electrical work', imagePath: AppAssets.test2),
    PopularService(
      id: 2,
      title: 'Appliance Repairs',
      imagePath: AppAssets.test5,
    ),
    PopularService(id: 3, title: 'Plumbing', imagePath: AppAssets.test1),
    PopularService(id: 4, title: 'Carpenting', imagePath: AppAssets.test4),
    PopularService(id: 5, title: 'AC maintenance', imagePath: AppAssets.test3),
  ];

  @override
  void initState() {
    super.initState();
    loadServiceProviders();
  }

  void loadServiceProviders() async {
    try {
      var data = await api.getRequest("ServiceProviders");
      print(data);

      if (!mounted) return; //check if widget is still mounted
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
    final highestRatedProviders = providers
        .where((p) => (p["rating"]?.toDouble() ?? 0) >= 3.7)
        .toList();

    return Scaffold(
      bottomNavigationBar: const CustomBottomNav(currentIndex: 0),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: const Icon(
          Icons.smart_toy,
          color: Color.fromARGB(255, 211, 250, 255),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => RecommenderScreen()),
          );
        },
      ),

      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 20, 16, 60),
                    child: BannerCard(),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 20,
                    right: 20,
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search here..',
                          hintStyle: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 15,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: AppColors.primary,
                            size: 24,
                          ),
                          suffixIcon: const Icon(
                            Icons.tune,
                            color: AppColors.primary,
                            size: 24,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white38,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),

            // ---------------- Popular services ----------------
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Popular services',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      'View all',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // horizontal list
            SliverToBoxAdapter(
              child: SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  itemCount: popularServices.length,
                  itemBuilder: (context, index) {
                    final service = popularServices[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ServiceProvidersScreen(
                              serviceId: service.id, // REQUIRED
                              serviceName: service.title, // REQUIRED
                            ),
                          ),
                        );
                      },
                      child: PopularServiceCard(
                        imagePath: service.imagePath,
                        title: service.title,
                        imageSize: 90,
                        textStyle: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 5)),

            // ---------------- Highest Rated ----------------
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Top Rated',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      'View all',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            if (loading)
              const SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 9,
                    childAspectRatio: 0.60,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final p = highestRatedProviders[index];
                    return ServiceProviderCard(
                      name: p["name"] ?? "Unknown",
                      job: (p["services"] as List<dynamic>).join(", "),
                      rating: p["rating"]?.toDouble() ?? 4.0,
                    );
                  }, childCount: highestRatedProviders.length),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
