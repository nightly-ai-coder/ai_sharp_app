import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/models/ai_tool.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 24),
                    _buildBanner(),
                    const SizedBox(height: 24),
                    _buildSectionTitle('热门工具'),
                    const SizedBox(height: 12),
                    _buildHotTools(),
                    const SizedBox(height: 24),
                    _buildSectionTitle('每日推荐'),
                    const SizedBox(height: 12),
                    _buildRecommendTools(),
                    if (controller.recentTools.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      _buildSectionTitle('最近使用'),
                      const SizedBox(height: 12),
                      _buildRecentTools(),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
                child: const Text(
                  'AI聚合平台',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '一站式AI工具箱，让创作更简单',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.notifications_rounded,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1, end: 0);
  }

  Widget _buildBanner() {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Icon(
              Icons.auto_awesome,
              size: 120,
              color: Colors.white.withOpacity(0.1),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '新品功能上线',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'AI图生视频，让你的图片动起来',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '立即体验 >',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1));
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 16,
          color: AppColors.textHint,
        ),
      ],
    );
  }

  Widget _buildHotTools() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: controller.hotTools.length,
      itemBuilder: (context, index) {
        final tool = controller.hotTools[index];
        return _buildToolCard(tool, index);
      },
    );
  }

  Widget _buildRecommendTools() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.recommendTools.length,
        itemBuilder: (context, index) {
          final tool = controller.recommendTools[index];
          return _buildRecommendCard(tool, index);
        },
      ),
    );
  }

  Widget _buildRecentTools() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: controller.recentTools.map((tool) {
        return _buildRecentChip(tool);
      }).toList(),
    );
  }

  Widget _buildToolCard(AiTool tool, int index) {
    return GestureDetector(
      onTap: () => controller.onToolTap(tool),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Color(tool.color).withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(tool.color).withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                IconData(tool.icon, fontFamily: 'MaterialIcons'),
                color: Color(tool.color),
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              tool.name,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: (index * 50).ms).fadeIn().scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1));
  }

  Widget _buildRecommendCard(AiTool tool, int index) {
    return GestureDetector(
      onTap: () => controller.onToolTap(tool),
      child: Container(
        width: 160,
        margin: EdgeInsets.only(right: index < controller.recommendTools.length - 1 ? 12 : 0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(tool.color).withOpacity(0.8),
              Color(tool.color).withOpacity(0.6),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              bottom: -10,
              child: Icon(
                IconData(tool.icon, fontFamily: 'MaterialIcons'),
                size: 60,
                color: Colors.white.withOpacity(0.2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    IconData(tool.icon, fontFamily: 'MaterialIcons'),
                    color: Colors.white,
                    size: 28,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tool.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: (index * 80).ms).fadeIn().slideX(begin: 0.2, end: 0);
  }

  Widget _buildRecentChip(AiTool tool) {
    return GestureDetector(
      onTap: () => controller.onToolTap(tool),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Color(tool.color).withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Color(tool.color).withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              IconData(tool.icon, fontFamily: 'MaterialIcons'),
              color: Color(tool.color),
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(
              tool.name,
              style: TextStyle(
                color: Color(tool.color),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
