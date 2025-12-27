import 'package:flutter/material.dart';
import 'package:shop/api/home.dart';
import 'package:shop/components/Home/custom_category.dart';
import 'package:shop/components/Home/custom_hot.dart';
import 'package:shop/components/Home/custom_more_list.dart';
import 'package:shop/components/Home/custom_slider.dart';
import 'package:shop/components/Home/custom_suggestion.dart';
import 'package:shop/utils/toast.dart';
import 'package:shop/viewmodels/home.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<BannerItem> _bannerList = [];
  List<CategoryItem> _categoryList = [];
  RecommendationResult _recommendationResult = RecommendationResult(
    id: "",
    title: "",
    subTypes: [],
  );

  // 热榜推荐
  RecommendationResult _inVogueResult = RecommendationResult(
    id: "",
    title: "",
    subTypes: [],
  );
  // 一站式推荐
  RecommendationResult _oneStopResult = RecommendationResult(
    id: "",
    title: "",
    subTypes: [],
  );

  // 推荐列表
  List<GoodDetailItem> _recommendList = [];

  List<Widget> _getScrollChildren() {
    return [
      SliverToBoxAdapter(child: CustomSlider(bannerList: _bannerList)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: CustomCategory(categoryList: _categoryList)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(
        child: CustomSuggestion(recommendationResult: _recommendationResult),
      ),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(
                child: CustomHot(result: _inVogueResult, type: "hot"),
              ),
              SizedBox(width: 10),
              Expanded(
                child: CustomHot(result: _oneStopResult, type: "step"),
              ),
            ],
          ),
        ),
      ),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      CustomMoreList(recommendList: _recommendList),
    ];
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      _paddingTop = 100;
      setState(() {});
      _key.currentState?.show();
    });
    _registerEvent();
  }

  Future<void> _getBannerList() async {
    _bannerList = await getBannerListAPI();
  }

  Future<void> _getCategoryList() async {
    _categoryList = await getCategoryListAPI();
  }

  Future<void> _getProductList() async {
    _recommendationResult = await getProductListAPI();
  }

  // 获取热榜推荐列表
  Future<void> _getInVogueList() async {
    _inVogueResult = await getInVogueListAPI();
  }

  // 获取一站式推荐列表
  Future<void> _getOneStopList() async {
    _oneStopResult = await getOneStopListAPI();
  }

  int _page = 1;
  bool _isLoading = false;
  bool _hasMore = true;

  // 获取推荐列表
  Future<void> _getRecommendList() async {
    if (_isLoading || !_hasMore) return;
    _isLoading = true;
    int requestLimit = _page * 8;
    _recommendList = await getRecommendListAPI({"limit": requestLimit});
    _isLoading = false;
    setState(() {});
    if (_recommendList.length < requestLimit) {
      _hasMore = false;
      return;
    }
    _page++;
  }

  Future<void> _registerEvent() async {
    // 注册监听事件
    _controller.addListener(() {
      // 滑动到底部
      if (_controller.position.pixels >=
          _controller.position.maxScrollExtent - 100) {
        // 获取推荐列表
        _getRecommendList();
      }
    });
  }

  Future<void> _onRefresh() async {
    _page = 1;
    _isLoading = false;
    _hasMore = true;
    await Future.wait([
      _getBannerList(),
      _getCategoryList(),
      _getProductList(),
      _getInVogueList(),
      _getOneStopList(),
      _getRecommendList(),
    ]);
    if (!mounted) return;
    Toast.showToast(context, "刷新成功");
    _paddingTop = 0;
    setState(() {});
  }

  final ScrollController _controller = ScrollController();

  final GlobalKey<RefreshIndicatorState> _key =
      GlobalKey<RefreshIndicatorState>();
  double _paddingTop = 0;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: _key,
      onRefresh: _onRefresh,
      child: AnimatedContainer(
        padding: EdgeInsets.only(top: _paddingTop),
        duration: Duration(milliseconds: 300),
        child: CustomScrollView(
          controller: _controller,
          slivers: _getScrollChildren(),
        ),
      ),
    );
  }
}
