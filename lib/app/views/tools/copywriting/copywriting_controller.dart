import 'package:get/get.dart';
import '../../../core/services/api_service.dart';

class CopywritingController extends GetxController {
  final ApiService _api = Get.find<ApiService>();

  final selectedType = '带货文案'.obs;
  final copywritingResult = ''.obs;
  final isGenerating = false.obs;

  final productName = ''.obs;
  final productFeature = ''.obs;

  final types = [
    {'id': 'beauty', 'name': '带货文案', 'icon': 0xe8f4},
    {'id': 'clothing', 'name': '小红书文案', 'icon': 0xe8f4},
    {'id': 'food', 'name': '短视频脚本', 'icon': 0xe8f4},
    {'id': 'home', 'name': '标题党', 'icon': 0xe8f4},
    {'id': 'digital', 'name': '朋友圈文案', 'icon': 0xe8f4},
  ];

  Future<void> generateCopywriting() async {
    if (productName.value.isEmpty) {
      Get.snackbar('提示', '请输入产品名称');
      return;
    }

    isGenerating.value = true;
    try {
      final response = await _api.post('/generate-copywriting', data: {
        'category': selectedType.value,
        'product_name': productName.value,
        'product_feature': productFeature.value,
      });

      if (response.data['success'] == true) {
        copywritingResult.value = response.data['copywriting'];
      }
    } catch (e) {
      Get.snackbar('错误', '生成失败');
    } finally {
      isGenerating.value = false;
    }
  }

  void copyToClipboard() {
    if (copywritingResult.value.isNotEmpty) {
      Get.snackbar('成功', '已复制到剪贴板');
    }
  }
}
