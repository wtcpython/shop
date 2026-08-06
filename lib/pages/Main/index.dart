import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:shop/api/user.dart';
import 'package:shop/pages/Cart/index.dart';
import 'package:shop/pages/Category/index.dart';
import 'package:shop/pages/Home/index.dart';
import 'package:shop/pages/Mine/index.dart';
import 'package:shop/stores/token_manager.dart';
import 'package:shop/stores/user_controller.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<Map<String, String>> _tabList = [
    {
      "icon": "lib/assets/ic_public_home_normal.png",
      "active_icon": "lib/assets/ic_public_home_active.png",
      "text": "首页",
    },
    {
      "icon": "lib/assets/ic_public_pro_normal.png",
      "active_icon": "lib/assets/ic_public_pro_active.png",
      "text": "分类",
    },
    {
      "icon": "lib/assets/ic_public_cart_normal.png",
      "active_icon": "lib/assets/ic_public_cart_active.png",
      "text": "购物车",
    },
    {
      "icon": "lib/assets/ic_public_my_normal.png",
      "active_icon": "lib/assets/ic_public_my_active.png",
      "text": "我的",
    },
  ];

  int _currentIndex = 0;

  List<AdaptiveNavigationDestination> _getTabBarWidgets() {
    return List.generate(_tabList.length, (int index) {
      return AdaptiveNavigationDestination(
        icon: AssetImage(_tabList[index]["icon"]!),
        selectedIcon: AssetImage(_tabList[index]["active_icon"]!),
        label: _tabList[index]["text"]!,
      );
    });
  }

  List<Widget> _getChildren() {
    return [HomeView(), CategoryView(), CartView(), MineView()];
  }

  @override
  void initState() {
    super.initState();
    _initUser();
  }

  final UserController _userController = Get.put(UserController());

  void _initUser() async {
    await tokenManager.init();
    final token = tokenManager.getToken();
    if (token.isNotEmpty) {
      _userController.updateUserInfo(await getUserProfileAPI());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      minimizeBehavior: TabBarMinimizeBehavior.never,
      body: IndexedStack(index: _currentIndex, children: _getChildren()),
      bottomNavigationBar: AdaptiveBottomNavigationBar(
        items: _getTabBarWidgets(),
        selectedIndex: _currentIndex,
        onTap: (int index) {
          _currentIndex = index;
          setState(() {});
        },
      ),
    );
  }
}
