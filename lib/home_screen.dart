import 'package:flutter/material.dart';
import 'app_config.dart';
import 'custom_drawer.dart';
import 'models/category_data.dart';
import 'news_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const ColorFilter darkCardFilter = ColorFilter.matrix(<double>[
    -0.8902,       0,       0, 0, 255,
          0, -0.8902,       0, 0, 255,
          0,       0, -0.8902, 0, 255,
          0,       0,       0, 1,   0,
  ]);

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.instance;
    final categories = CategoryData.categories;

    return ListenableBuilder(
      listenable: config,
      builder: (context, child) {
        final isDark = config.isDark;
        final bgColor = isDark ? const Color(0xFF171717) : Colors.white;
        final textColor = isDark ? Colors.white : Colors.black;

        return Scaffold(
          backgroundColor: bgColor,
          drawer: const CustomDrawer(),
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            leading: Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu, color: textColor, size: 28),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.search, color: textColor, size: 28),
                onPressed: () {},
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    config.tr('Good Morning'),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    config.tr('Here is Some News For You'),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isDark ? Colors.grey[400] : const Color(0xFF6E6E6E),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: categories.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        // Business, Technology, Health have left-oriented buttons (< View All)
                        final isLeftButton = category.id == 'business' ||
                            category.id == 'technology' ||
                            category.id == 'health';

                        return InteractiveCategoryCard(
                          category: category,
                          isLeftButton: isLeftButton,
                          isDark: isDark,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class InteractiveCategoryCard extends StatefulWidget {
  final CategoryData category;
  final bool isLeftButton;
  final bool isDark;

  const InteractiveCategoryCard({
    super.key,
    required this.category,
    this.isLeftButton = false,
    this.isDark = false,
  });

  @override
  State<InteractiveCategoryCard> createState() =>
      _InteractiveCategoryCardState();
}

class _InteractiveCategoryCardState extends State<InteractiveCategoryCard> {
  double _arrowOffset = 0.0;

  void _triggerAction() async {
    setState(() {
      _arrowOffset = widget.isLeftButton ? -8.0 : 8.0;
    });

    await Future.delayed(const Duration(milliseconds: 120));

    if (mounted) {
      setState(() {
        _arrowOffset = 0.0;
      });

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => NewsListScreen(
            categoryTitle: widget.category.name,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardWidget = Image.asset(
      widget.category.imagePath,
      fit: BoxFit.fitWidth,
      width: double.infinity,
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _triggerAction,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          transform: Matrix4.translationValues(_arrowOffset, 0, 0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: widget.isDark
                ? ColorFiltered(
                    colorFilter: HomeScreen.darkCardFilter,
                    child: cardWidget,
                  )
                : cardWidget,
          ),
        ),
      ),
    );
  }
}
