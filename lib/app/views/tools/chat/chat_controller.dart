import 'package:get/get.dart';

class ChatController extends GetxController {
  final messages = <Map<String, dynamic>>[
    {'role': 'assistant', 'content': '你好！我是AI助手，有什么可以帮你的吗？'},
  ].obs;

  final inputText = ''.obs;
  final isTyping = false.obs;

  Future<void> sendMessage() async {
    if (inputText.value.trim().isEmpty) return;

    final userMessage = {'role': 'user', 'content': inputText.value};
    messages.add(userMessage);
    final question = inputText.value;
    inputText.value = '';

    isTyping.value = true;

    try {
      await Future.delayed(const Duration(seconds: 1));
      final response = _generateResponse(question);
      messages.add({'role': 'assistant', 'content': response});
    } catch (e) {
      messages.add({'role': 'assistant', 'content': '抱歉，我遇到了一些问题，请稍后再试。'});
    } finally {
      isTyping.value = false;
    }
  }

  String _generateResponse(String question) {
    return '这是一个演示回复。您的问题是：$question\n\nAI助手可以帮您：\n• 回答各种问题\n• 写文案、改文章\n• 写方案、做规划\n• 代码编写和调试';
  }

  void clearChat() {
    messages.value = [
      {'role': 'assistant', 'content': '对话已清空，有什么可以帮你的吗？'},
    ];
  }
}
