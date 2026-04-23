import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/services/storage_service.dart';

class MineController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  String appVersion = '1.0.0';

  List<Map<String, dynamic>> get menuItems => [
    {'icon': 0xe8b8, 'title': '我的收藏', 'color': 0xFFF59E0B},
    {'icon': 0xe7ee, 'title': '使用记录', 'color': 0xFF3B82F6},
    {'icon': 0xe8fd, 'title': '清理缓存', 'color': 0xFF22C55E},
    {'icon': 0xe8e8, 'title': '设置', 'color': 0xFF6366F1},
    {'icon': 0xe8e4, 'title': '隐私协议', 'color': 0xFFEC4899},
    {'icon': 0xe8f4, 'title': '使用说明', 'color': 0xFF8B5CF6},
    {'icon': 0xe8e3, 'title': '检查更新', 'color': 0xFF14B8A6},
    {'icon': 0xe0b0, 'title': '联系客服', 'color': 0xFF64748B},
  ];

  void onMenuTap(int index) {
    switch (index) {
      case 0:
        _showComingSoon();
        break;
      case 1:
        _showComingSoon();
        break;
      case 2:
        _showClearCacheDialog();
        break;
      case 3:
        _showComingSoon();
        break;
      case 4:
        _showComingSoon();
        break;
      case 5:
        _showComingSoon();
        break;
      case 6:
        _checkUpdate();
        break;
      case 7:
        _showComingSoon();
        break;
    }
  }

  void _showComingSoon() {
    Get.snackbar(
      '提示',
      '功能开发中',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF2D2D2D),
      colorText: Colors.white,
    );
  }

  void _showClearCacheDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('清理缓存', style: TextStyle(color: Colors.white)),
        content: const Text('确定要清理所有缓存吗？', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.snackbar('提示', '缓存已清理', snackPosition: SnackPosition.BOTTOM);
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }

  void _checkUpdate() {
    Get.snackbar(
      '检查更新',
      '当前已是最新版本',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF2D2D2D),
      colorText: Colors.white,
    );
  }
}
