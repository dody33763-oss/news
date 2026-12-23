import 'package:flutter/material.dart';
import 'api/api_service.dart';
import 'app_config.dart';
import 'custom_drawer.dart';
import 'full_article_screen.dart';
import 'models/news_article_model.dart';

class NewsListScreen extends StatefulWidget {
  final String categoryTitle;

  const NewsListScreen({
    super.key,
    this.categoryTitle = 'General',
  });

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  int selectedSourceIndex = 0;
  bool isLoading = true;

  List<Map<String, String>> sourcesList = [
    {'id': '', 'name': 'ABC News'},
    {'id': '', 'name': 'Aftenposten'},
    {'id': '', 'name': 'ANSA.it'},
    {'id': '', 'name': 'Ary News'},
    {'id': '', 'name': 'Axios'},
  ];

  List<NewsArticle> articles = [];

  @override
  void initState() {
    super.initState();
    _loadNewsData();
  }

  Future<void> _loadNewsData() async {
    setState(() {
      isLoading = true;
    });

    // 1. Fetch sources from API
    final fetchedSources = await ApiService.getSources(widget.categoryTitle);
    if (fetchedSources.isNotEmpty) {
      sourcesList = fetchedSources;
    }

    // 2. Fetch news articles from API
    final sourceId = sourcesList.isNotEmpty ? sourcesList[selectedSourceIndex]['id'] : null;
    final fetchedArticles = await ApiService.getNewsArticles(
      category: widget.categoryTitle,
      sourceId: sourceId,
    );

    if (mounted) {
      setState(() {
        if (fetchedArticles.isNotEmpty) {
          articles = fetchedArticles;
        } else {
          // Fallback static articles if API returns empty list or offline
          articles = _getFallbackArticles();
        }
        isLoading = false;
      });
    }
  }

  Future<void> _onSourceSelected(int index) async {
    setState(() {
      selectedSourceIndex = index;
      isLoading = true;
    });

    final sourceId = sourcesList[index]['id'];
    final fetchedArticles = await ApiService.getNewsArticles(
      category: widget.categoryTitle,
      sourceId: sourceId,
    );

    if (mounted) {
      setState(() {
        if (fetchedArticles.isNotEmpty) {
          articles = fetchedArticles;
        } else {
          articles = _getFallbackArticles();
        }
        isLoading = false;
      });
    }
  }

  List<NewsArticle> _getFallbackArticles() {
    return const [
      NewsArticle(
        title:
            '40-year-old man falls 200 feet to his death while canyoneering at national park',
        author: 'Jon Haworth',
        timeAgo: '15 minutes ago',
        imageUrl:
            'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?auto=format&fit=crop&w=800&q=80',
        content:
            'A 40-year-old man has fallen approximately 200 feet to his death while canyoneering with three others at Zion National Park in Utah, authorities confirmed.\r\n\r\nThe incident occurred on Saturday when the... [+1529 chars]',
      ),
      NewsArticle(
        title:
            'Nobel Prize in physics awarded to two scientists for machine learning discoveries',
        author: 'DANIEL NIEMANN Associated Press,\nMIKE CORDER Associated Press',
        timeAgo: '18 minutes ago',
        imageUrl:
            'https://images.unsplash.com/photo-1531482615713-2afd69097998?auto=format&fit=crop&w=800&q=80',
        content:
            'The Nobel Prize in physics was awarded Tuesday to John Hopfield and Geoffrey Hinton for discoveries and inventions that enable machine learning with artificial neural networks.\r\n\r\nTheir pioneering work laid the groundwork for modern artificial intelligence... [+1820 chars]',
      ),
    ];
  }

  void _showArticleDetailsModal(BuildContext context, NewsArticle article) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return Container(
          margin: const EdgeInsets.all(12.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C1E),
            borderRadius: BorderRadius.circular(24.0),
            border: Border.all(color: Colors.white24, width: 1),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Article Image
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Image.network(
                  article.imageUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      width: double.infinity,
                      color: Colors.grey[800],
                      child: const Icon(
                        Icons.newspaper,
                        size: 50,
                        color: Colors.white54,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              // Article Content Details
              Text(
                article.content,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.4,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 20),

              // View Full Article Button
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(modalContext); // Close modal bottom sheet
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => FullArticleScreen(article: article),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'View Full Articel',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.instance;

    return ListenableBuilder(
      listenable: config,
      builder: (context, child) {
        final isDark = config.isDark;
        final bgColor = isDark ? const Color(0xFF171717) : Colors.white;
        final textColor = isDark ? Colors.white : Colors.black;
        final subTextColor = isDark ? Colors.grey[400] : Colors.grey[600];
        final borderColor = isDark ? Colors.white60 : Colors.black;

        return Scaffold(
          backgroundColor: bgColor,
          drawer: const CustomDrawer(),
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            centerTitle: true,
            leading: Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu, color: textColor, size: 28),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),
            title: Text(
              widget.categoryTitle,
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.w500,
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
            child: Column(
              children: [
                const SizedBox(height: 8),

                // 1. Horizontal News Sources Tab Bar
                SizedBox(
                  height: 48,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: sourcesList.length,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemBuilder: (context, index) {
                      final isSelected = index == selectedSourceIndex;

                      return GestureDetector(
                        onTap: () => _onSourceSelected(index),
                        child: Padding(
                          padding: const EdgeInsets.only(right: 24.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                sourcesList[index]['name'] ?? '',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w400,
                                  color: isSelected
                                      ? textColor
                                      : (isDark
                                          ? Colors.grey[400]
                                          : Colors.grey[700]),
                                ),
                              ),
                              const SizedBox(height: 6),
                              if (isSelected)
                                Container(
                                  height: 3,
                                  width: 45,
                                  decoration: BoxDecoration(
                                    color: textColor,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // 2. Vertical News Articles List
                Expanded(
                  child: isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: _loadNewsData,
                          color: isDark ? Colors.white : Colors.black,
                          child: ListView.builder(
                            itemCount: articles.length,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 8.0),
                            physics: const BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              final article = articles[index];

                              return GestureDetector(
                                onTap: () {
                                  _showArticleDetailsModal(context, article);
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 20.0),
                                  padding: const EdgeInsets.all(12.0),
                                  decoration: BoxDecoration(
                                    color: bgColor,
                                    borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      color: borderColor,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Article Image
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(16.0),
                                        child: Image.network(
                                          article.imageUrl,
                                          height: 210,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              height: 210,
                                              width: double.infinity,
                                              color: Colors.grey[300],
                                              child: const Icon(
                                                Icons.newspaper,
                                                size: 50,
                                                color: Colors.grey,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      const SizedBox(height: 12),

                                      // Article Title
                                      Text(
                                        article.title,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: textColor,
                                          height: 1.25,
                                        ),
                                      ),
                                      const SizedBox(height: 12),

                                      // Article Author & Time Ago Row
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              'By : ${article.author}',
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: subTextColor,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            article.timeAgo,
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: subTextColor,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
