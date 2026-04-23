import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ImageToolsController extends GetxController {
  final picker = ImagePicker();

  final selectedTool = '抠图'.obs;
  final sourceImage = Rxn<File>();
  final isProcessing = false.obs;
  final processedImageUrl = ''.obs;

  final tools = [
    {'id': 'remove_bg', 'name': '抠图去背景', 'icon': 0xe8b8, 'color': 0xFF6366F1},
    {'id': 'restore', 'name': '图片修复', 'icon': 0xe8b8, 'color': 0xFF22C55E},
    {'id': 'enlarge', 'name': '高清放大', 'icon': 0xe8b8, 'color': 0xFFF59E0B},
    {'id': 'id_photo', 'name': '证件照换底', 'icon': 0xe8b8, 'color': 0xFFEC4899},
  ];

  Future<void> pickImage() async {
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      sourceImage.value = File(image.path);
    }
  }

  Future<void> processImage() async {
    if (sourceImage.value == null) {
      Get.snackbar('提示', '请先选择图片');
      return;
    }

    isProcessing.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));
      processedImageUrl.value = 'https://picsum.photos/512/512?random=processed';
    } catch (e) {
      Get.snackbar('错误', '处理失败');
    } finally {
      isProcessing.value = false;
    }
  }
}
