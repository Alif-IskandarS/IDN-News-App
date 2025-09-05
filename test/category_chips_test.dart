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
    
    // Put them in GetX
    Get.put<NewsController>(newsController);
    Get.put<ThemeController>(themeController);
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Category chips should display all categories', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CategoryChips(),
        ),
      ),
    );

    // Verify all category display names are present
    final categories = NewsCategory.getAllCategories();
    for (var category in categories) {
      expect(find.text(category.displayName), findsOneWidget);
    }
  });

  testWidgets('Tapping category chips should change selectedCategory', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CategoryChips(),
        ),
      ),
    );

    // Get initial selected category
    final initialCategory = newsController.selectedCategory.value;
    print('Initial category: $initialCategory');

    // Tap the Business category chip
    await tester.tap(find.text('Bisnis'));
    await tester.pump();

    // Verify that selectedCategory was updated
    expect(newsController.selectedCategory.value, 'business');
    print('After tapping Bisnis: ${newsController.selectedCategory.value}');

    // Tap the Entertainment category chip
    await tester.tap(find.text('Hiburan'));
    await tester.pump();

    // Verify that selectedCategory was updated again
    expect(newsController.selectedCategory.value, 'entertainment');
    print('After tapping Hiburan: ${newsController.selectedCategory.value}');

    // Tap the Sports category chip
    await tester.tap(find.text('Olahraga'));
    await tester.pump();

    // Verify that selectedCategory was updated again
    expect(newsController.selectedCategory.value, 'sports');
    print('After tapping Olahraga: ${newsController.selectedCategory.value}');
  });

  testWidgets('Each category chip press should select a different category', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CategoryChips(),
        ),
      ),
    );

    final categories = NewsCategory.getAllCategories();
    final selectedCategories = <String>[];

    // Tap through all categories and record the selections
    for (var category in categories) {
      await tester.tap(find.text(category.displayName));
      await tester.pump();
      
      selectedCategories.add(newsController.selectedCategory.value);
      print('Selected: ${newsController.selectedCategory.value}');
    }

    // Verify we have the same number of selections as categories
    expect(selectedCategories.length, categories.length);
    
    // Verify all selected categories are unique (each tap should change the category)
    final uniqueCategories = selectedCategories.toSet();
    expect(uniqueCategories.length, categories.length,
        reason: 'Each category selection should be unique');
  });

  testWidgets('Category names should be different after each button press', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CategoryChips(),
        ),
      ),
    );

    final selectedCategories = <String>[];

    // Tap several different categories
    await tester.tap(find.text('Bisnis'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);

    await tester.tap(find.text('Hiburan'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);

    await tester.tap(find.text('Olahraga'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);

    await tester.tap(find.text('Teknologi'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);

    // Verify that all selected categories are different
    expect(selectedCategories.toSet().length, selectedCategories.length,
        reason: 'Each button press should select a different category name');
    
    print('Selected categories: $selectedCategories');
    print('Unique categories: ${selectedCategories.toSet()}');
  });
}
