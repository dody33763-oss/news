import 'package:flutter/material.dart';
import 'app_config.dart';
import 'models/news_article_model.dart';

class FullArticleScreen extends StatelessWidget {
  final NewsArticle article;

  const FullArticleScreen({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.instance;

    return ListenableBuilder(
      listenable: config,
      builder: (context, child) {
        final isDark = config.isDark;
        final bgColor = isDark ? const Color(0xFF171717) : Colors.white;
        final textColor = isDark ? Colors.white : Colors.black87;
        final subTextColor = isDark ? Colors.grey[400] : Colors.grey[600];

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () => Navigator.pop(context),
            ),
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    'abc',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  'NEWS',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1.0),
              child: Divider(
                height: 1.0,
                color: isDark ? Colors.white24 : Colors.grey[300],
              ),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Headline Title
                  Text(
                    article.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Subtitle Summary
                  Text(
                    'The man was hiking with three others through Heaps Canyon when he fell.',
                    style: TextStyle(
                      fontSize: 15,
                      color: isDark ? Colors.grey[300] : Colors.grey[700],
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Author Byline
                  RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 14, color: textColor),
                      children: [
                        const TextSpan(text: 'By '),
                        TextSpan(
                          text: article.author.contains('\n')
                              ? article.author.split('\n').first
                              : article.author,
                          style: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Published Date
                  Text(
                    'October 8, 2024, 9:38 AM',
                    style: TextStyle(
                      fontSize: 13,
                      color: subTextColor,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Social Sharing Bar
                  Row(
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: Icon(Icons.facebook, size: 22, color: textColor),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: Text(
                          '𝕏',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: Icon(Icons.email_outlined, size: 22, color: textColor),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: Icon(Icons.link, size: 22, color: textColor),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Video / Image Media Container
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Image.network(
                          article.imageUrl,
                          height: 230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 230,
                              width: double.infinity,
                              color: Colors.grey[800],
                              child: const Icon(
                                Icons.image,
                                size: 50,
                                color: Colors.white54,
                              ),
                            );
                          },
                        ),
                      ),

                      // Centered Video Play Button
                      Container(
                        padding: const EdgeInsets.all(14.0),
                        decoration: const BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),

                      // Duration Badge (Bottom Left)
                      Positioned(
                        left: 12,
                        bottom: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0, vertical: 4.0),
                          decoration: BoxDecoration(
                            color: Colors.black87,
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                          child: const Text(
                            '1:13',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Image Caption
                  Text(
                    'National headlines from ABC News Catch up on the developing stories making headlines.',
                    style: TextStyle(
                      fontSize: 12,
                      color: subTextColor,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Divider(color: isDark ? Colors.white24 : Colors.grey[300]),
                  const SizedBox(height: 16),

                  // Paragraph 1
                  Text(
                    'A 40-year-old man has fallen approximately 200 feet to his death while canyoneering with three others at Zion National Park in Utah, authorities confirmed.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.55,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Paragraph 2
                  Text(
                    'The incident occurred on Saturday when the group of four were following their permitted itinerary through Heaps Canyon when the man fell around 200 feet, according to a statement from the National Park Service.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.55,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
