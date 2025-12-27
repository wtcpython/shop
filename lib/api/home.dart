import 'package:shop/constants/index.dart';
import 'package:shop/utils/dio_request.dart';
import 'package:shop/viewmodels/home.dart';

Future<List<BannerItem>> getBannerListAPI() async {
  return ((await dioRequest.get(HttpConstants.bannerList)) as List).map((item) {
    return BannerItem.fromJSON(item as Map<String, dynamic>);
  }).toList();
}

Future<List<CategoryItem>> getCategoryListAPI() async {
  return ((await dioRequest.get(HttpConstants.categoryList)) as List).map((
    item,
  ) {
    return CategoryItem.fromJSON(item as Map<String, dynamic>);
  }).toList();
}

Future<RecommendationResult> getProductListAPI() async {
  return RecommendationResult.fromJSON(
    await dioRequest.get(HttpConstants.productList),
  );
}

// 热榜推荐
Future<RecommendationResult> getInVogueListAPI() async {
  // 返回请求
  return RecommendationResult.fromJSON(
    await dioRequest.get(HttpConstants.inVogueList),
  );
}

// 一站式推荐
Future<RecommendationResult> getOneStopListAPI() async {
  // 返回请求
  return RecommendationResult.fromJSON(
    await dioRequest.get(HttpConstants.oneStopList),
  );
}

// 推荐列表
Future<List<GoodDetailItem>> getRecommendListAPI(
  Map<String, dynamic> params,
) async {
  // 返回请求
  return ((await dioRequest.get(HttpConstants.recommendList, params: params))
          as List)
      .map((item) {
        return GoodDetailItem.fromJSON(item as Map<String, dynamic>);
      })
      .toList();
}
