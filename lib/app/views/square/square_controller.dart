import 'package:get/get.dart';
import '../../core/models/ai_tool.dart';

class SquareController extends GetxController {
  final categories = [
    {'id': 'all', 'name': '全部', 'icon': 0xe3dc},
    {'id': 'video', 'name': '视频工具', 'icon': 0xef68},
    {'id': 'image', 'name': '图片工具', 'icon': 0xe3f4},
    {'id': 'copywriting', 'name': '文案工具', 'icon': 0xe8f4},
    {'id': 'audio', 'name': '音频工具', 'icon': 0xe029},
    {'id': 'chat', 'name': 'AI对话', 'icon': 0xef89},
  ];

  final tools = <AiTool>[
    AiTool(id: 'video', name: '图文转视频', icon: 0xef68, color: 0xFF6366F1, category: 'video', description: '上传图片生成带货视频'),
    AiTool(id: 'copywriting', name: 'AI文案生成', icon: 0xe8f4, color: 0xFFEC4899, category: 'copywriting', description: '带货文案/小红书文案/短视频脚本'),
    AiTool(id: 'drawing', name: 'AI绘画', icon: 0xe900, color: 0xFFF59E0B, category: 'image', description: '文生图/图生图/写真'),
    AiTool(id: 'voiceover', name: 'AI配音', icon: 0xe029, color: 0xFF22C55E, category: 'audio', description: '多音色配音/方言/变速'),
    AiTool(id: 'image_tools', name: '图片工具箱', icon: 0xe3f4, color: 0xFF3B82F6, category: 'image', description: '抠图/去背景/修复/放大'),
    AiTool(id: 'chat', name: 'AI问答', icon: 0xef89, color: 0xFF8B5CF6, category: 'chat', description: '智能问答/写方案/改文案'),
    AiTool(id: 'subtitle', name: 'AI字幕', icon: 0xe894, color: 0xFF14B8A6, category: 'video', description: '自动加字幕/双语字幕'),
    AiTool(id: 'remove_watermark', name: '去水印', icon: 0xe9f9, color: 0xFF64748B, category: 'video', description: '短视频去水印'),
    AiTool(id: 'video_clip', name: '视频剪辑', icon: 0xe070, color: 0xFFEAB308, category: 'video', description: '剪辑/增强/画面优化'),
    AiTool(id: 'photo_restoration', name: '图片修复', icon: 0xe8b8, color: 0xFF06B6D4, category: 'image', description: '老照片修复/高清放大'),
    AiTool(id: 'id_photo', name: '证件照', icon: 0xe7f3, color: 0xFFF472B6, category: 'image', description: '换底色/美颜/尺寸调整'),
    AiTool(id: 'ecommerce', name: '电商主图', icon: 0xf233, color: 0xFF10B981, category: 'image', description: '电商主图/海报设计'),
  ];

  final selectedCategory = 'all'.obs;

  List<AiTool> get filteredTools {
    if (selectedCategory.value == 'all') return tools;
    return tools.where((t) => t.category == selectedCategory.value).toList();
  }

  void selectCategory(String categoryId) {
    selectedCategory.value = categoryId;
  }

  void onToolTap(AiTool tool) {
    switch (tool.id) {
      case 'video':
        Get.toNamed('/tools/video');
        break;
      case 'copywriting':
        Get.toNamed('/tools/copywriting');
        break;
      case 'drawing':
        Get.toNamed('/tools/drawing');
        break;
      case 'voiceover':
        Get.toNamed('/tools/voiceover');
        break;
      case 'image_tools':
        Get.toNamed('/tools/image-tools');
        break;
      case 'chat':
        Get.toNamed('/tools/chat');
        break;
      default:
        Get.snackbar('提示', '功能开发中，敬请期待');
    }
  }
}
