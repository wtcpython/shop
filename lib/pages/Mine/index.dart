import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop/api/mine.dart';
import 'package:shop/components/Home/custom_more_list.dart';
import 'package:shop/components/Mine/custom_guass.dart';
import 'package:shop/stores/token_manager.dart';
import 'package:shop/stores/user_controller.dart';
import 'package:shop/viewmodels/home.dart';
import 'package:shop/viewmodels/user.dart';

class MineView extends StatefulWidget {
  const MineView({super.key});

  @override
  State<MineView> createState() => _MineViewState();
}

class _MineViewState extends State<MineView> {
  final UserController _userController = Get.find();

  Widget _getLogout() {
    return AdaptiveButton(
      label: "退出",
      style: AdaptiveButtonStyle.bordered,
      minSize: const Size(64, 36),
      onPressed: () {
        AdaptiveAlertDialog.show(
          context: context,
          title: "提示",
          message: "确定要退出登录吗？",
          actions: [
            AlertAction(
              title: "取消",
              style: AlertActionStyle.cancel,
              onPressed: () {},
            ),
            AlertAction(
              title: "确定",
              onPressed: () async {
                await tokenManager.removeToken();
                _userController.updateUserInfo(UserInfo.fromJSON({}));
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 40, top: 80, bottom: 20),
      child: Row(
        children: [
          Obx(() {
            return CircleAvatar(
              radius: 26,
              backgroundImage: _userController.userInfo.value.avatar.isNotEmpty
                  ? NetworkImage(_userController.userInfo.value.avatar)
                  : const AssetImage('lib/assets/goods_avatar.png')
                        as ImageProvider,
              backgroundColor: Colors.white,
            );
          }),

          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() {
                  return GestureDetector(
                    child: Text(
                      _userController.userInfo.value.account.isNotEmpty
                          ? _userController.userInfo.value.account
                          : '立即登录',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      if (_userController.userInfo.value.id.isNotEmpty) {
                        return;
                      }
                      Navigator.pushNamed(context, '/login');
                    },
                  );
                }),
              ],
            ),
          ),
          Obx(
            () => _userController.userInfo.value.id.isNotEmpty
                ? _getLogout()
                : Container(),
          ),
        ],
      ),
    );
  }

  Widget _buildVipCard() {
    return Padding(
      padding: EdgeInsets.zero,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 239, 197, 153),
        ),
        child: Row(
          children: [
            Image.asset("lib/assets/ic_user_vip.png", width: 30, height: 30),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                '升级商城会员，尊享无限免邮',
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(128, 44, 26, 1),
                ),
              ),
            ),
            AdaptiveButton.child(
              onPressed: () {},
              color: const Color.fromRGBO(126, 43, 26, 1),
              padding: EdgeInsets.zero,
              borderRadius: BorderRadius.circular(18),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  '立即开通',
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    Widget item(String pic, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(pic, width: 30, height: 30, fit: BoxFit.cover),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      );
    }

    return Padding(
      padding: EdgeInsets.zero,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            item("lib/assets/ic_user_collect.png", '我的收藏'),
            item("lib/assets/ic_user_history.png", '我的足迹'),
            item("lib/assets/ic_user_unevaluated.png", '我的客服'),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderModule() {
    Widget orderItem(String pic, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(pic, width: 30, height: 30, fit: BoxFit.cover),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      );
    }

    return AdaptiveFormSection.insetGrouped(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '我的订单',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  orderItem("lib/assets/ic_user_order.png", '全部订单'),
                  orderItem("lib/assets/ic_user_obligation.png", '待付款'),
                  orderItem("lib/assets/ic_user_unreceived.png", '待发货'),
                  orderItem("lib/assets/ic_user_unshipped.png", '待收货'),
                  orderItem("lib/assets/ic_user_unevaluated.png", '待评价'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  final List<GoodDetailItem> _list = [];
  final Map<String, dynamic> _params = {"page": 1, "pageSize": 10};

  @override
  void initState() {
    super.initState();
    _getGuessList();
    _registerEvent();
  }

  bool _isLoading = false;
  bool _hasMore = true;
  void _getGuessList() async {
    if (_isLoading || !_hasMore) return;
    _isLoading = true;
    final GoodsDetailsItems result = await getGuessListAPI(_params);
    _isLoading = false;
    _list.addAll(result.items);
    setState(() {});
    if (_params["page"] >= result.pages) {
      _hasMore = false;
    } else {
      _params["page"] += 1;
    }
  }

  void _registerEvent() {
    _controller.addListener(() {
      if (_controller.position.pixels <
          _controller.position.maxScrollExtent - 100) {
        _getGuessList();
      }
    });
  }

  final ScrollController _controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: _controller,
      slivers: [
        SliverToBoxAdapter(child: _buildHeader()),
        SliverToBoxAdapter(
          child: AdaptiveFormSection.insetGrouped(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            clipBehavior: Clip.antiAlias,
            children: [
              Column(children: [_buildVipCard(), _buildQuickActions()]),
            ],
          ),
        ),
        SliverToBoxAdapter(child: _buildOrderModule()),
        SliverPersistentHeader(delegate: CustomGuass(), pinned: true),
        CustomMoreList(recommendList: _list),
      ],
    );
  }
}
