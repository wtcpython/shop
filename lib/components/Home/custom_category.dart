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
    final width = MediaQuery.sizeOf(context).width;
    final itemCount = widget.categoryList.length;
    final itemWidth =
        MediaQuery.orientationOf(context) == Orientation.landscape &&
            itemCount > 0 &&
            width > itemCount * 100
        ? width / itemCount - 20
        : 80.0;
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
              width: itemWidth,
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
