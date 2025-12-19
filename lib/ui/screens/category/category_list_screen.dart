import 'package:ecommerce/ui/widgets/dialogs/sort_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../widgets/misc/custom_appbar.dart';
import '../../../../data/models/mock_data.dart';
import '../../widgets/misc/title_widget.dart';
import '../../widgets/misc/category_list.dart';
import '../../widgets/misc/filterstop_bar.dart';
import '../../widgets/misc/favorite_circle_btn.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreen();
}

class _ProductListScreen extends State<ProductListScreen> {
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
        showShadow: false,
        showBack: true,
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
            const SectionTitle(title: 'Women’s tops'),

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
              onSortTap: () {
                SortBottomSheet.show(context, (selectedValue) {});
              },
              onGridTap: () {
                setState(() {
                  isGrid = !isGrid;
                });
              },
            ),

            Expanded(
              child: isGrid
                  ? GridView.builder(
                      itemCount: mockProducts4.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.55,
                          ),
                      itemBuilder: (context, i) {
                        final p = mockProducts4[i];

                        final image = p['image'];
                        final title = p['title'] ?? "";
                        final price = p['price'] ?? "";
                        final _ = p['color'] ?? 'Blue';
                        final _ = p['size'] ?? 'L';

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
                                          SizedBox(height: 5),
                                          Text(
                                            "mango",
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: "metropolis",
                                              color: Colors.grey,
                                            ),
                                          ),

                                          Text(
                                            title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              fontFamily: "metropolis",
                                            ),
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            price,
                                            style: const TextStyle(
                                              fontSize: 14,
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
                                  color: const Color.fromARGB(255,255,255,255,),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 6,
                                      spreadRadius: 2,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: FavoriteCircleBtn(
                                  svgPath: 'assets/icons/inactive copy.svg',
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    )
                  : ListView.separated(
                      itemCount: mockProducts4.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 5),
                      itemBuilder: (context, i) {
                        final p = mockProducts4[i];

                        final image = p['image'];
                        final title = p['title'] ?? "";
                        final price = p['price'] ?? "";
                        final _ = p['color'] ?? 'Blue';
                        final _ = p['size'] ?? 'L';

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
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(height: 4),
                                            Text(
                                              title,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                                fontFamily: "metropolis",
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  "mango",
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Colors.grey,
                                                    fontFamily: "metropolis",
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 6),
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
                              bottom: 2,
                              right: 20,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 6,
                                      spreadRadius: 2,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: FavoriteCircleBtn(
                                    svgPath: 'assets/icons/inactive copy.svg',
                                  ),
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
