import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../controllers/theme_controller.dart';

class CategoryChips extends StatelessWidget {
  final NewsController controller = Get.find<NewsController>();
  final ThemeController themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 70,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Obx(
        () {
          // Access reactive values to ensure Obx rebuilds when they change
          final selectedCategory = controller.selectedCategory.value;
          final isDarkMode = themeController.isDarkMode.value;

          print(
            'Building CategoryChips with selectedCategory: $selectedCategory, theme: $isDarkMode',
          );

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              final category = controller.categories[index];
              final isSelected = selectedCategory == category.name;

              return Padding(
                padding: EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () {
                    print('Chip pressed: ${category.name}');
                    controller.selectedCategory.value = category.name;
                    print(
                      'selectedCategory updated to: ${controller.selectedCategory.value}',
                    );
                    controller.fetchNewsByCategory(category.name);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    margin: EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (isDarkMode ? Colors.blue[700] : Colors.blue[600])
                          : (isDarkMode ? Colors.grey[800] : Colors.grey[200]),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: isSelected ? Colors.blue[800]! : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: isSelected ? [
                        BoxShadow(
                          color: Colors.blue[200]!.withOpacity(0.3),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        )
                      ] : null,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          category.icon,
                          size: 18,
                          color: isSelected
                              ? Colors.white
                              : (isDarkMode ? Colors.grey[300] : Colors.grey[700]),
                        ),
                        SizedBox(width: 6),
                        Text(
                          category.displayName,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : (isDarkMode ? Colors.grey[300] : Colors.grey[700]),
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
