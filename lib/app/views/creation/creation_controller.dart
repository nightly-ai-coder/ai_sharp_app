import 'package:get/get.dart';

class CreationController extends GetxController {
  final selectedTab = 0.obs;
  final works = <Map<String, dynamic>>[];

  void selectTab(int index) {
    selectedTab.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    loadWorks();
  }

  void loadWorks() {
    works.value = [
      {'id': '1', 'type': 'video', 'title': '美妆产品带货视频', 'thumbnail': '', 'createTime': '2024-01-15'},
      {'id': '2', 'type': 'image', 'title': 'AI生成商品主图', 'thumbnail': '', 'createTime': '2024-01-14'},
      {'id': '3', 'type': 'copywriting', 'title': '服装带货文案', 'thumbnail': '', 'createTime': '2024-01-13'},
      {'id': '4', 'type': 'video', 'title': '美食推荐视频', 'thumbnail': '', 'createTime': '2024-01-12'},
    ];
  }
}
