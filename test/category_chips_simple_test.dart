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
    Get.testMode = true;
    
    // Create controllers
    newsController = NewsController();
    themeController = ThemeController();
    
    // Initialize categories without network calls
    newsController.categories.value = NewsCategory.getAllCategories();
    
    Get.put<NewsController>(newsController);
    Get.put<ThemeController>(themeController);
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Category chips should update selectedCategory when tapped', (WidgetTester tester) async {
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

    // Find and tap the Business category
    final businessChip = find.text('Bisnis');
    expect(businessChip, findsOneWidget);
    
    await tester.tap(businessChip);
    await tester.pump();

    // Verify category changed
    expect(newsController.selectedCategory.value, 'business');

    // Find and tap the Entertainment category
    final entertainmentChip = find.text('Hiburan');
    expect(entertainmentChip, findsOneWidget);
    
    await tester.tap(entertainmentChip);
    await tester.pump();

    // Verify category changed again
    expect(newsController.selectedCategory.value, 'entertainment');

    // Verify the categories are different
    expect('business', isNot(equals('entertainment')));
  });

  testWidgets('Each category chip press should select a different category name', (WidgetTester tester) async {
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

    // Tap Entertainment category
    await tester.tap(find.text('Hiburan'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);

    // Tap Health category
    await tester.tap(find.text('Kesehatan'));
    await tester.pump();
    selectedCategories.add(newsController.selectedCategory.value);

    // Verify all selected categories are different
    expect(selectedCategories.length, 3);
    expect(selectedCategories.toSet().length, 3, 
        reason: 'Each button press should select a different category name');
    
    print('Selected categories: $selectedCategories');
  });

  testWidgets('Category names should change with each button press', (WidgetTester tester) async {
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

    // Store the category before and after each tap
    final changes = <Map<String, String>>[];

    // First tap - Business
    final beforeFirst = newsController.selectedCategory.value;
    await tester.tap(find.text('Bisnis'));
    await tester.pump();
    final afterFirst = newsController.selectedCategory.value;
    changes.add({'before': beforeFirst, 'after': afterFirst});

    // Second tap - Entertainment
    final beforeSecond = newsController.selectedCategory.value;
    await tester.tap(find.text('Hiburan'));
    await tester.pump();
    final afterSecond = newsController.selectedCategory.value;
    changes.add({'before': beforeSecond, 'after': afterSecond});

    // Verify that each tap changed the category
    for (var change in changes) {
      expect(change['before'], isNot(equals(change['after'])),
          reason: 'Category should change from ${change['before']} to ${change['after']}');
    }

    // Verify all final categories are different
    final finalCategories = changes.map((c) => c['after']).toSet();
    expect(finalCategories.length, changes.length,
        reason: 'Each button press should result in a different category');
  });
}
