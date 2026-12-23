import 'package:flutter/material.dart';
import 'app_config.dart';

class CustomDrawer extends StatelessWidget {
  final VoidCallback? onGoHome;

  const CustomDrawer({super.key, this.onGoHome});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final config = AppConfig.instance;

    return Drawer(
      width: screenWidth * 0.75,
      child: ListenableBuilder(
        listenable: config,
        builder: (context, child) {
          final isDark = config.isDark;
          final isArabic = config.isArabic;

          final selectedThemeStr = isDark
              ? (isArabic ? 'داكن' : 'Dark')
              : (isArabic ? 'فاتح' : 'Light');
          final selectedLangStr = isArabic ? 'العربية' : 'English';

          final themeOptions = isArabic ? ['داكن', 'فاتح'] : ['Dark', 'Light'];
          final langOptions = isArabic ? ['العربية', 'English'] : ['Arabic', 'English'];

          return Column(
            children: [
              // 1. Header Section
              Container(
                height: 180,
                width: double.infinity,
                color: isDark ? const Color(0xFF242424) : Colors.white,
                alignment: Alignment.center,
                child: Text(
                  config.tr('News App'),
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),

              // 2. Body Section
              Expanded(
                child: Container(
                  color: isDark ? const Color(0xFF171717) : const Color(0xFF2C2C2E),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Item 1: Go To Home
                        InkWell(
                          onTap: () {
                            Navigator.pop(context); // Close drawer
                            // Return back to HomeScreen if open from another screen
                            Navigator.of(context).popUntil((route) => route.isFirst);
                            if (onGoHome != null) {
                              onGoHome!();
                            }
                          },
                          child: Row(
                            children: [
                              const Icon(Icons.home_outlined, color: Colors.white, size: 28),
                              const SizedBox(width: 16),
                              Text(
                                config.tr('Go To Home'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),
                        const Divider(color: Colors.white24, thickness: 1),
                        const SizedBox(height: 20),

                        // Item 2: Theme
                        Row(
                          children: [
                            const Icon(Icons.palette_outlined, color: Colors.white, size: 26),
                            const SizedBox(width: 16),
                            Text(
                              config.tr('Them'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildDropdown(
                          value: selectedThemeStr,
                          items: themeOptions,
                          onChanged: (newValue) {
                            if (newValue != null) {
                              config.setTheme(newValue);
                            }
                          },
                        ),

                        const SizedBox(height: 20),
                        const Divider(color: Colors.white24, thickness: 1),
                        const SizedBox(height: 20),

                        // Item 3: Language
                        Row(
                          children: [
                            const Icon(Icons.language, color: Colors.white, size: 26),
                            const SizedBox(width: 16),
                            Text(
                              config.tr('Language'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildDropdown(
                          value: selectedLangStr,
                          items: langOptions,
                          onChanged: (newValue) {
                            if (newValue != null) {
                              config.setLanguage(newValue);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 52,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: const Color(0xFF262626),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white, size: 30),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
