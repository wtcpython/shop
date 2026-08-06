import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:shop/viewmodels/home.dart';

class CustomCategory extends StatefulWidget {
  final List<CategoryItem> categoryList;
  const CustomCategory({super.key, required this.categoryList});

  @override
  State<CustomCategory> createState() => _CustomCategoryState();
}

class _CustomCategoryState extends State<CustomCategory> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.categoryList.length,
        itemBuilder: (BuildContext context, int index) {
          final category = widget.categoryList[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: SizedBox(
              width: 80,
              height: 100,
              child: AdaptiveButton.child(
                onPressed: () {},
                style: AdaptiveButtonStyle.tinted,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(category.picture, width: 40, height: 40),
                    Text(category.name),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
