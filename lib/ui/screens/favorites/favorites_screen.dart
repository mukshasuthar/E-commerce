import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../widgets/misc/custom_appbar.dart';
import '../../../../data/models/mock_data.dart';
import '../../widgets/misc/title_widget.dart';
import '../../widgets/misc/category_list.dart';
import '../../widgets/misc/filterstop_bar.dart';
import '../../widgets/misc/favorite_circle_btn.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  int selected = 0;

  bool isGrid = false;

  List<String> categories = [
    "T-shirts",
    "Crop Tops",
    "Shoes",
    "Jeans",
    "shirt",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "",
        showBack: false,
        showSearch: true,
        leftIcon: "assets/icons/Chevron.svg",
        searchIcon: "assets/icons/baseline-search-24px.svg",
      ),
      backgroundColor: Color.fromRGBO(249, 249, 249, 1),
      body: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(title: 'Favorites'),

            const SizedBox(height: 12),

            BlackCategoryList(
              items: categories,
              selectedIndex: selected,
              onTap: (i) {
                setState(() => selected = i);
              },
            ),

            FilterSortBar(
              filterIcon: "assets/icons/baseline-filter_list-24px.svg",
              sortIcon: "assets/icons/baseline-swap_vert-24px.svg",
              gridIcon: isGrid
                  ? "assets/icons/View copy 2.svg"
                  : "assets/icons/View.svg",

              onFilterTap: () {},
              onSortTap: () {},
              onGridTap: () {
                setState(() {
                  isGrid = !isGrid;
                });
              },
            ),

            const SizedBox(height: 20),

            Expanded(
              child: isGrid
                  ? GridView.builder(
                      itemCount: mockProducts2.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.55,
                          ),
                      itemBuilder: (context, i) {
                        final p = mockProducts2[i];

                        final image = p['image'];
                        final title = p['title'] ?? "";
                        final price = p['price'] ?? "";
                        final color = p['color'] ?? 'Blue';
                        final size = p['size'] ?? 'L';

                        return Stack(
                          children: [
                            Center(
                              child: Container(
                                height: 299,
                                width: 164,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(8),
                                      ),
                                      child: image != null
                                          ? Image.asset(
                                              image,
                                              width: double.infinity,
                                              height: 184,
                                              fit: BoxFit.cover,
                                            )
                                          : Container(
                                              height: 184,
                                              width: double.infinity,
                                              color: Colors.grey.shade300,
                                            ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Row(
                                                children: List.generate(
                                                  5,
                                                  (index) => Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          right: 2,
                                                        ),
                                                    child: SvgPicture.asset(
                                                      'assets/icons/star.svg',
                                                      width: 11,
                                                      height: 11,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const Text(
                                                "(10)",
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),

                                          Text(
                                            p["brand"] ?? "Lime",
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: "metropolis",
                                            ),
                                          ),

                                          Text(
                                            title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              fontFamily: "metropolis",
                                            ),
                                          ),

                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "Color: ",
                                                  style: TextStyle(
                                                    color: Colors.grey.shade600,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: color,
                                                  style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const WidgetSpan(
                                                  child: SizedBox(width: 20),
                                                ),
                                                TextSpan(
                                                  text: "Size: ",
                                                  style: TextStyle(
                                                    color: Colors.grey.shade600,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: size,
                                                  style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          Text(
                                            price,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Positioned(
                              top: 190,
                              right: 15,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color.fromRGBO(244, 67, 54, 1),
                                  shape: BoxShape.circle,
                                ),
                                child: FavoriteCircleBtn(
                                  svgPath: 'assets/icons/icon copy 2.svg',
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    )
                  : ListView.separated(
                      itemCount: mockProducts2.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 5),
                      itemBuilder: (context, i) {
                        final p = mockProducts2[i];

                        final image = p['image'];
                        final title = p['title'] ?? "";
                        final price = p['price'] ?? "";
                        final color = p['color'] ?? 'Blue';
                        final size = p['size'] ?? 'L';

                        return Stack(
                          children: [
                            Center(
                              child: Container(
                                height: 115,
                                width: 343,
                                margin: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        bottomLeft: Radius.circular(8),
                                      ),
                                      child: image != null
                                          ? Image.asset(
                                              image,
                                              width: 104,
                                              height: 120,
                                              fit: BoxFit.cover,
                                            )
                                          : Container(
                                              width: 100,
                                              height: 100,
                                              color: Colors.grey.shade300,
                                              child: const Icon(
                                                Icons.image_not_supported,
                                              ),
                                            ),
                                    ),
                                    // const SizedBox(width: 10),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  p["brand"] ?? "Brand",
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Color.fromRGBO(
                                                      155,
                                                      155,
                                                      155,
                                                      1,
                                                    ),
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: "metropolis",
                                                  ),
                                                ),
                                                SvgPicture.asset(
                                                  'assets/icons/Shape.svg',
                                                  height: 14,
                                                  width: 14,
                                                  color: Colors.grey,
                                                ),
                                              ],
                                            ),

                                            const SizedBox(height: 4),

                                            Text(
                                              title,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                                fontFamily: "metropolis",
                                              ),
                                            ),

                                            const SizedBox(height: 4),

                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: "Color: ",
                                                    style: TextStyle(
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: color,
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  const WidgetSpan(
                                                    child: SizedBox(width: 20),
                                                  ),
                                                  TextSpan(
                                                    text: "Size: ",
                                                    style: TextStyle(
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: size,
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            const SizedBox(height: 8),

                                            Row(
                                              children: [
                                                Text(
                                                  price,
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w700,
                                                    fontFamily: "metropolis",
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                Padding(
                                                  padding:
                                                      EdgeInsetsGeometry.only(
                                                        left: 40,
                                                      ),
                                                  child: Row(
                                                    children: List.generate(
                                                      5,
                                                      (index) => Padding(
                                                        padding:
                                                            const EdgeInsets.only(
                                                              right: 2,
                                                            ),
                                                        child: SvgPicture.asset(
                                                          'assets/icons/star.svg',
                                                          width: 11,
                                                          height: 11,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                const Text(
                                                  "(10)",
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: 99,
                              right: 15,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color.fromRGBO(244, 67, 54, 1),
                                  shape: BoxShape.circle,
                                ),
                                child: FavoriteCircleBtn(
                                  svgPath: 'assets/icons/icon copy 2.svg',
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
