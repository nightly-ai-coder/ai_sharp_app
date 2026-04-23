import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/services/api_service.dart';

class VoiceoverController extends GetxController {
  final ApiService _api = Get.find<ApiService>();

  final text = ''.obs;
  final selectedVoice = 'zh-CN-XiaoxiaoNeural'.obs;
  final selectedSpeed = 1.0.obs;
  final isGenerating = false.obs;

  final generatedAudioUrl = ''.obs;

  final voices = [
    {'id': 'zh-CN-XiaoxiaoNeural', 'name': '晓晓', 'gender': '女'},
    {'id': 'zh-CN-YunxiNeural', 'name': '云希', 'gender': '男'},
    {'id': 'zh-CN-YunyangNeural', 'name': '云扬', 'gender': '男'},
    {'id': 'zh-CN-XiaoyiNeural', 'name': '小艺', 'gender': '女'},
  ];

  final speeds = [0.5, 0.75, 1.0, 1.25, 1.5];

  Future<void> generateVoiceover() async {
    if (text.value.isEmpty) {
      Get.snackbar('提示', '请输入配音文本');
      return;
    }

    isGenerating.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));
      generatedAudioUrl.value = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Example-1.mp3';
      Get.snackbar('成功', '配音生成完成');
    } catch (e) {
      Get.snackbar('错误', '生成失败');
    } finally {
      isGenerating.value = false;
    }
  }
}
