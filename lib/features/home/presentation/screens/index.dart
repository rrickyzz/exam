import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_dimensions.dart';
import 'package:exam/features/auth/presentation/widgets/bottomnav.dart';
import 'package:exam/features/auth/presentation/widgets/feature_content.dart';
import 'package:exam/features/auth/presentation/widgets/news_item.dart';
import 'package:exam/features/auth/presentation/widgets/searchfield.dart';
import 'package:exam/features/auth/presentation/widgets/tabitem.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentBottomIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8fafc),
      bottomNavigationBar: BottomNav(
        currentIndex: _currentBottomIndex,
        onTap: (index) {
          setState(() {
            _currentBottomIndex = index;
          });
        },
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: MediaQuery.of(context).size.width * 0.8,
        leading: const Padding(
          padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.screenHorizontalPadding),
          child: Searchfield(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenHorizontalPadding),
            child: TextButton(
              onPressed: () {},
              child: Stack(
                children: [
                  SvgPicture.asset('assets/images/bell.svg',
                      colorFilter: const ColorFilter.mode(
                          AppColors.primaryVariant, BlendMode.srcIn)),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                          color: AppColors.error,
                          borderRadius: BorderRadius.circular(50)),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            color: Colors.white, // TabBar background color
            child: TabBar(
              tabAlignment: TabAlignment.start,
              controller: _tabController,
              isScrollable: true,
              labelColor: AppColors.primaryVariant,
              unselectedLabelColor: Colors.black54,
              indicatorColor: AppColors.primaryVariant,
              tabs: const [
                Tab(
                    child: AppTabItem(
                        assetPath: 'assets/images/trend.svg',
                        label: 'For you')),
                Tab(
                    child: AppTabItem(
                        assetPath: 'assets/images/news.svg', label: 'News')),
                Tab(
                    child: AppTabItem(
                        assetPath: 'assets/images/community.svg',
                        label: 'Public Service')),
                Tab(
                    child: AppTabItem(
                        assetPath: 'assets/images/people.svg',
                        label: 'Service')),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab 1 content
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.screenHorizontalPadding),
                  child: Row(
                    children: [
                      Text('Featured News',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color: const Color(0XFF334155),
                                  fontWeight: FontWeight.w600)),
                      const Spacer(),
                      TextButton(
                        onPressed: () {},
                        style:
                            Theme.of(context).textButtonTheme.style?.copyWith(
                                  foregroundColor: WidgetStateProperty.all(
                                      const Color(0xFF64748B)),
                                  textStyle: WidgetStateProperty.all(
                                    const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                        child: const Text('See More'),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.screenHorizontalPadding),
                  child: FeatureContent(),
                ),
                const NewsItem(
                    author: 'newspost',
                    imagePath: 'assets/images/baloon.png',
                    title:
                        'News Celebrating Prosperity: Chinese New Year 2025 Kicks Off with Joy and Tradition',
                    iconPath: 'assets/images/news.svg',
                    category: 'News',
                    type: NewsType.article,
                    isVideo: false),
                const NewsItem(
                    author: 'newspost',
                    imagePath: 'assets/images/baloon.png',
                    title:
                        'News Celebrating Prosperity: Chinese New Year 2025 Kicks Off with Joy and Tradition',
                    iconPath: 'assets/images/news.svg',
                    category: 'Community',
                    type: NewsType.social,
                    isVideo: false),
                const NewsItem(
                    author: 'newspost',
                    imagePath: 'assets/images/dark.jpg',
                    title:
                        '2025 Industry Outlook: Key Trends Shaping the Future of Business',
                    iconPath: 'assets/images/news.svg',
                    category: 'News',
                    type: NewsType.article,
                    isVideo: true),
                const SizedBox(height: 20),
                const NewsItem(
                    author: 'Bacoor, Cavite',
                    imagePath: 'assets/images/writing.jpg',
                    title:
                        'Stay Safe: Classes Canceled in Cavite Due to Heavy Rainfall',
                    iconPath: 'assets/images/community.svg',
                    category: 'Public Service',
                    type: NewsType.article,
                    isVideo: true)
              ],
            ),
          ),
          // Tab 2
          const Center(child: Text("News Tab Content")),
          // Tab 3
          const Center(child: Text("Public Service Tab Content")),
          // Tab 4
          const Center(child: Text("Service Tab Content")),
        ],
      ),
    );
  }
}
