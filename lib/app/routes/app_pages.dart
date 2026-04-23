import 'package:get/get.dart';
import '../views/main/main_view.dart';
import '../views/home/home_controller.dart';
import '../views/square/square_controller.dart';
import '../views/creation/creation_controller.dart';
import '../views/mine/mine_controller.dart';
import '../views/tools/copywriting/copywriting_controller.dart';
import '../views/tools/drawing/drawing_controller.dart';
import '../views/tools/image_tools/image_tools_controller.dart';
import '../views/tools/video/video_controller.dart';
import '../views/tools/chat/chat_controller.dart';
import '../views/tools/voiceover/voiceover_controller.dart';

class AppPages {
  static const initial = Routes.main;

  static final routes = [
    GetPage(
      name: Routes.main,
      page: () => const MainView(),
      bindings: [
        BindingsBuilder(() {
          Get.lazyPut(() => HomeController());
          Get.lazyPut(() => SquareController());
          Get.lazyPut(() => CreationController());
          Get.lazyPut(() => MineController());
        }),
      ],
    ),
    GetPage(
      name: Routes.copywriting,
      page: () => const CopywritingView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CopywritingController());
      }),
    ),
    GetPage(
      name: Routes.drawing,
      page: () => const DrawingView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DrawingController());
      }),
    ),
    GetPage(
      name: Routes.imageTools,
      page: () => const ImageToolsView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ImageToolsController());
      }),
    ),
    GetPage(
      name: Routes.video,
      page: () => const VideoView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => VideoController());
      }),
    ),
    GetPage(
      name: Routes.chat,
      page: () => const ChatView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ChatController());
      }),
    ),
    GetPage(
      name: Routes.voiceover,
      page: () => const VoiceoverView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => VoiceoverController());
      }),
    ),
  ];
}

abstract class Routes {
  static const main = '/main';
  static const copywriting = '/tools/copywriting';
  static const drawing = '/tools/drawing';
  static const imageTools = '/tools/image-tools';
  static const video = '/tools/video';
  static const chat = '/tools/chat';
  static const voiceover = '/tools/voiceover';
}
