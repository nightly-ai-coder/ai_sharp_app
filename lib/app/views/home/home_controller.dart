import 'package:get/get.dart';
import '../../core/services/storage_service.dart';
import '../../core/models/ai_tool.dart';

class HomeController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  final hotTools = <AiTool>[
    AiTool(id: 'video', name: '图文转视频', icon: Icons.video_library_rounded, color: 0xFF6366F1, category: 'video'),
    AiTool(id: 'copywriting', name: 'AI文案', icon: Icons.edit_note_rounded, color: 0xFFEC4899, category: 'copywriting'),
    AiTool(id: 'drawing', name: 'AI绘画', icon: Icons.brush_rounded, color: 0xFFF59E0B, category: 'drawing'),
    AiTool(id: 'voiceover', name: 'AI配音', icon: Icons.mic_rounded, color: 0xFF22C55E, category: 'voiceover'),
    AiTool(id: 'image_tools', name: '图片工具', icon: Icons.image_rounded, color: 0xFF3B82F6, category: 'image'),
    AiTool(id: 'chat', name: 'AI问答', icon: Icons.chat_rounded, color: 0xFF8B5CF6, category: 'chat'),
  ];

  final recommendTools = <AiTool>[
    AiTool(id: 'video', name: '带货视频', icon: Icons.shopping_bag_rounded, color: 0xFF6366F1, category: 'video'),
    AiTool(id: 'drawing', name: '商品主图', icon: Icons.photo_camera_rounded, color: 0xFFF59E0B, category: 'drawing'),
    AiTool(id: 'copywriting', name: '种草文案', icon: Icons.local_offer_rounded, color: 0xFFEC4899, category: 'copywriting'),
    AiTool(id: 'voiceover', name: '产品解说', icon: Icons.record_voice_over_rounded, color: 0xFF22C55E, category: 'voiceover'),
  ];

  List<String> get recentToolIds => _storage.recentTools;
  List<AiTool> get recentTools => recentToolIds
      .map((id) => allTools.firstWhere((t) => t.id == id, orElse: () => allTools.first))
      .toList();

  final allTools = <AiTool>[
    AiTool(id: 'video', name: '图文转视频', icon: Icons.video_library_rounded, color: 0xFF6366F1, category: 'video'),
    AiTool(id: 'copywriting', name: 'AI文案', icon: Icons.edit_note_rounded, color: 0xFFEC4899, category: 'copywriting'),
    AiTool(id: 'drawing', name: 'AI绘画', icon: Icons.brush_rounded, color: 0xFFF59E0B, category: 'drawing'),
    AiTool(id: 'voiceover', name: 'AI配音', icon: Icons.mic_rounded, color: 0xFF22C55E, category: 'voiceover'),
    AiTool(id: 'image_tools', name: '图片工具', icon: Icons.image_rounded, color: 0xFF3B82F6, category: 'image'),
    AiTool(id: 'chat', name: 'AI问答', icon: Icons.chat_rounded, color: 0xFF8B5CF6, category: 'chat'),
    AiTool(id: 'subtitle', name: 'AI字幕', icon: Icons.closed_caption_rounded, color: 0xFF14B8A6, category: 'subtitle'),
    AiTool(id: 'remove_watermark', name: '去水印', icon: Icons.cleaning_services_rounded, color: 0xFF64748B, category: 'video'),
  ];

  void onToolTap(AiTool tool) {
    _storage.addRecentTool(tool.id);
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
    }
  }
}
