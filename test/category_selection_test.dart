import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_application_7/widgets/category_chips.dart';
import 'package:flutter_application_7/controllers/news_controller.dart';
import 'package:flutter_application_7/controllers/theme_controller.dart';
import 'package:flutter_application_7/models/news_category.dart';

void main() {
  late NewsController newsController;
  late ThemeController themeController;

  setUp(() {
    // Initialize GetX
    Get.testMode = true;
    
    // Create real controllers
    newsController = NewsController();
    themeController = ThemeController();
    
    // Initialize categories without network calls
    newsController.categories.value = NewsCategory.getAllCategories();
    
    // Put them in GetX
    Get.put<NewsController>(newsController);
    Get.put<ThemeController>(themeController);
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Category selection changes category name on each tap', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: CategoryChips(),
          ),
        ),
      ),
    );

    // Verify initial state
    expect(newsController.selectedCategory.value, 'general');
    print('Initial category: ${newsController.selectedCategory.value}');

    // Test tapping different categories and verify category name changes
    final categories = NewsCategory.getAllCategories();
    final selectedCategories = <String>[];

    // Tap through first 4 categories (to avoid layout issues)
    for (int i = 0; i < 4 && i < categories.length; i++) {
      final category = categories[i];
      
      // Tap the category chip
      await tester.tap(find.text(category.displayName));
      await tester.pump();
      
      // Record the selected category
      selectedCategories.add(newsController.selectedCategory.value);
      print('After tapping ${category.displayName}: ${newsController.selectedCategory.value}');
      
      // Verify the category was updated
      expect(newsController.selectedCategory.value, category.name);
    }

    // Verify that each tap resulted in a different category
    final uniqueCategories = selectedCategories.toSet();
    expect(uniqueCategories.length, selectedCategories.length,
        reason: 'Each category tap should select a different category name');
    
    print('All selected categories were unique: $selectedCategories');
  });

  testWidgets('Category name changes with each button press', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: CategoryChips(),
          ),
        ),
      ),
    );

    final selectedCategories = <String>[];

    // Tap Business category
    await tester.tap(find.text('Bisnis'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);
    print('After Bisnis: ${newsController.selectedCategory.value}');

    // Tap Entertainment category
    await tester.tap(find.text('Hiburan'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);
    print('After Hiburan: ${newsController.selectedCategory.value}');

    // Tap Health category
    await tester.tap(find.text('Kesehatan'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);
    print('After Kesehatan: ${newsController.selectedCategory.value}');

    // Verify all selected categories are different
    expect(selectedCategories.length, 3);
    expect(selectedCategories.toSet().length, 3, 
        reason: 'Each button press should select a different category name');
    
    print('Selected categories: $selectedCategories');
    print('Unique categories: ${selectedCategories.toSet()}');
  });
}
