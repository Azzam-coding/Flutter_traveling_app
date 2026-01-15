import 'package:flutter/material.dart';
import 'package:first_app/app_data.dart';
import 'package:first_app/widgets/category.item.dart';

class CategoriesScrean extends StatefulWidget {
  const CategoriesScrean({super.key});

  @override
  State<CategoriesScrean> createState() => _CategoriesScreanState();
}

class _CategoriesScreanState extends State<CategoriesScrean> {
  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: const EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200,
        childAspectRatio: 7 / 8,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      children:
          Categories_data.map(
            (Categoriesdata) => CategoryItem(
              title: Categoriesdata.title,
              imageUrl: Categoriesdata.imageUrl,
              Id: Categoriesdata.id,
            ),
          ).toList(),
    );
  }
}
