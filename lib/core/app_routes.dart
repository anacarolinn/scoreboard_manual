import 'package:get/route_manager.dart';
import 'package:scoreboard_manual/screens/scoreboard/scoreboard.dart';

abstract class AppRoutes {
  static final List<GetPage> pages = [
    GetPage(name: '/', page: () => Scoreboard()),
  ];
}
