import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/services/api_service.dart';
import 'dart:io';

class VideoController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  final picker = ImagePicker();

  final selectedImages = <File>[].obs;
  final selectedTemplate = '美妆模板'.obs;
  final selectedBgm = '温馨舒缓'.obs;
  final selectedEffect = '淡入淡出'.obs;
  final enableSubtitle = true.obs;

  final copywriting = ''.obs;
  final voiceover = ''.obs;
  final title = ''.obs;

  final isGenerating = false.obs;
  final progress = 0.0.obs;

  final templates = ['美妆模板', '服饰模板', '美食模板', '家居模板', '数码模板', '日用模板'];
  final bgmList = ['欢快节奏', '时尚潮流', '温馨舒缓', '动感活力'];
  final effects = ['淡入淡出', '滑动切换', '缩放动画', '卡点特效'];

  String? generatedVideoUrl;

  Future<void> pickImages() async {
    try {
      final images = await picker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );
      if (images.isNotEmpty) {
        selectedImages.value = images.map((e) => File(e.path)).toList();
      }
    } catch (e) {
      Get.snackbar('错误', '选择图片失败: $e');
    }
  }

  void removeImage(int index) {
    selectedImages.removeAt(index);
  }

  Future<void> generateVideo() async {
    if (selectedImages.isEmpty) {
      Get.snackbar('提示', '请先选择图片');
      return;
    }
    if (copywriting.value.isEmpty) {
      Get.snackbar('提示', '请输入文案');
      return;
    }

    isGenerating.value = true;
    progress.value = 0.0;

    try {
      progress.value = 0.3;

      final response = await _api.uploadFiles(
        '/generate-video',
        selectedImages,
        fields: {
          'template': selectedTemplate.value,
          'copywriting': copywriting.value,
          'voiceover': voiceover.value.isNotEmpty ? voiceover.value : copywriting.value,
          'title': title.value,
          'bgm': selectedBgm.value,
          'effect': selectedEffect.value,
          'enable_subtitle': enableSubtitle.value.toString(),
          'subtitle_font': 'SimHei',
        },
      );

      progress.value = 1.0;

      if (response.data['success'] == true) {
        generatedVideoUrl = _api.getMediaUrl(response.data['video_url']);
        Get.snackbar('成功', '视频生成完成');
      } else {
        Get.snackbar('错误', response.data['detail'] ?? '生成失败');
      }
    } catch (e) {
      Get.snackbar('错误', '生成失败: $e');
    } finally {
      isGenerating.value = false;
    }
  }

  Future<void> generateCopywriting(String category) async {
    try {
      final response = await _api.get('/generate-copywriting', params: {'category': category});
      if (response.data['success'] == true) {
        copywriting.value = response.data['copywriting'];
        voiceover.value = response.data['voiceover'];
        title.value = response.data['title'];
      }
    } catch (e) {
      Get.snackbar('错误', '生成文案失败');
    }
  }
}
