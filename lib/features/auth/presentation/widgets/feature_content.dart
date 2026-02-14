import 'package:flutter/material.dart';

class FeatureContent extends StatelessWidget {
  const FeatureContent({super.key});

  @override
  Widget build(BuildContext context) {
    final CarouselController controller = CarouselController();
    final List<Map<String, String>> features = [
      {
        'image': 'assets/images/f2.png',
        'title': '🚨 Breaking News: Massive Fire Engulfs Warehouse in Cavite 🔥'
      },
      {
        'image': 'assets/images/f1.png',
        'title': 'Kindness Project Sparks Global Movement'
      },
      {
        'image': 'assets/images/f1.png',
        'title': 'Kindness Project Sparks Global Movement'
      },
    ];

    return SizedBox(
      height: 280,
      child: Column(
        children: [
          SizedBox(
            height: 240,
            child: CarouselView.weighted(
                flexWeights: [3, 2],
                children: features
                    .map((e) => Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: e['image'] == 'assets/images/f2.png'
                                ? const Color(0XFFFFBF00)
                                : Colors.transparent,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 225,
                                height: 120,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    e['image']!,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                width: 225,
                                child: Text(
                                  e['title'] ?? '',
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                          color: const Color(0XFF1E293B),
                                          fontWeight: FontWeight.w500),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Acme News · 1h ago',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(
                                        color: const Color(0XFF1E293B),
                                        fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ))
                    .toList()),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                    color: const Color(0XFF94A3B8),
                    borderRadius: BorderRadius.circular(50)),
              ),
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                    color: const Color(0XFFE2E8F0),
                    borderRadius: BorderRadius.circular(50)),
              ),
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                    color: const Color(0XFFE2E8F0),
                    borderRadius: BorderRadius.circular(50)),
              ),
            ],
          )
        ],
      ),
    );
  }
}
