import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/services/api_service.dart';
import 'dart:io';

class DrawingController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  final picker = ImagePicker();

  final selectedMode = '文生图'.obs;
  final prompt = ''.obs;
  final negativePrompt = ''.obs;
  final selectedStyle = '默认'.obs;
  final selectedSize = '1:1'.obs;

  final sourceImage = Rxn<File>();
  final isGenerating = false.obs;
  final generatedImages = <String>[].obs;

  final modes = ['文生图', '图生图', '写真'];
  final styles = ['默认', '写实', '动漫', '油画', '水彩', '素描', '3D渲染'];
  final sizes = ['1:1', '16:9', '9:16', '4:3', '3:4'];

  Future<void> pickSourceImage() async {
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      sourceImage.value = File(image.path);
    }
  }

  Future<void> generateImage() async {
    if (prompt.value.isEmpty) {
      Get.snackbar('提示', '请输入描述词');
      return;
    }

    isGenerating.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));
      generatedImages.add('https://picsum.photos/512/512?random=${DateTime.now().millisecondsSinceEpoch}');
    } catch (e) {
      Get.snackbar('错误', '生成失败');
    } finally {
      isGenerating.value = false;
    }
  }

  void clearResult() {
    generatedImages.clear();
  }
}
