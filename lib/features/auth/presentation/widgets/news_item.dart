import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

enum NewsType { article, social }

class NewsItem extends StatelessWidget {
  final String? iconPath;
  final String? imagePath;
  final String? category;
  final String? title;
  final String? author;
  final bool isVideo;

  final NewsType type;
  const NewsItem(
      {super.key,
      required this.type,
      this.iconPath,
      this.imagePath,
      this.category,
      this.title,
      this.author,
      required this.isVideo});

  @override
  Widget build(BuildContext context) {
    return type == NewsType.article
        ? Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.screenHorizontalPadding,
                vertical: 12),
            margin: EdgeInsets.symmetric(
                horizontal: AppDimensions.screenHorizontalPadding, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (iconPath != null)
                      SvgPicture.asset(
                        iconPath!,
                        width: 20,
                        height: 20,
                      ),
                    if (category != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        category ?? '',
                        style:
                            Theme.of(context).textTheme.displaySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0XFF1E293B),
                                ),
                      )
                    ]
                  ],
                ),
                type == NewsType.article && !isVideo
                    ? Row(children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.45,
                          child: Text(title ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0XFF334155),
                                  )),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox(
                            width: 160,
                            height: 120,
                            child: Image.asset(
                              imagePath ?? '',
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      ])
                    : Column(children: [
                        const SizedBox(height: 8),
                        Text(title ?? '',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0XFF334155),
                                )),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 160,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  imagePath ?? '',
                                  width: double.infinity,
                                  height: 160,
                                  fit: BoxFit.fitWidth,
                                ),
                              ),
                              if (isVideo)
                                const Center(
                                  child: Icon(Icons.play_arrow_rounded,
                                      color: Colors.white, size: 32),
                                )
                            ],
                          ),
                        )
                      ]),
                if (type == NewsType.article)
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(author ?? '',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.primaryVariant,
                                      )),
                              const SizedBox(width: 8),
                              Row(
                                children: [
                                  Text('Just now',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            color: const Color(0XFF94A3B8),
                                          )),
                                ],
                              ),
                            ],
                          ),
                          IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.more_horiz,
                                color: Color(0XFF94A3B8),
                              ))
                        ],
                      ),
                    ],
                  )
              ],
            ),
          )
        : Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: AppDimensions.screenHorizontalPadding,
            ),
            margin: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: AppDimensions.screenHorizontalPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (iconPath != null)
                      SvgPicture.asset(
                        'assets/images/people.svg',
                        width: 20,
                        height: 20,
                      ),
                    if (category != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        category ?? '',
                        style:
                            Theme.of(context).textTheme.displaySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0XFF1E293B),
                                ),
                      )
                    ]
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 20,
                          backgroundImage:
                              AssetImage('assets/images/avatar.jpg'),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Alfonso George',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0XFF1E293B),
                                  )),
                              Text('4h ago',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0XFF94A3B8),
                                  ))
                            ],
                          ),
                        )
                      ],
                    ),
                    ElevatedButton(
                        onPressed: () {},
                        style: ButtonStyle(
                            padding: const WidgetStatePropertyAll(
                              EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            ),
                            backgroundColor: WidgetStateProperty.all(
                              AppColors.primaryVariant,
                            ),
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  4,
                                ),
                              ),
                            )),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.add,
                              size: 16,
                              color: Colors.white,
                            ),
                            Text('Follow',
                                style: TextStyle(color: Colors.white)),
                          ],
                        )),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Our small business just reached a huge milestone: 5,000 happy customer... See more',
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: const Color(0XFF475569)),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/cafe.jpg',
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.fitWidth,
                  ),
                ),
                const SizedBox(height: 8),
                Row(children: [
                  SvgPicture.asset(
                    'assets/images/favorite.svg',
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '7904',
                    style: GoogleFonts.poppins(
                        color: const Color(0XFFEF4444),
                        fontSize: 12,
                        fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(width: 16),
                  SvgPicture.asset(
                    'assets/images/chat.svg',
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '120',
                    style: GoogleFonts.poppins(
                        color: const Color(0XFF94A3B8),
                        fontSize: 12,
                        fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(width: 16),
                  SvgPicture.asset(
                    'assets/images/bookmark-02 (2).svg',
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '120',
                    style: GoogleFonts.poppins(
                        color: const Color(0XFF94A3B8),
                        fontSize: 12,
                        fontWeight: FontWeight.w400),
                  ),
                ])
              ],
            ),
          );
  }
}
