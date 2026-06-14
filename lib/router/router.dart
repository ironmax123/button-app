import 'package:button_app/ui/home/screen.dart';
import 'package:button_app/ui/iss_control_room/screen.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/iss-control-room',
      builder: (context, state) => const IssControlRoomScreen(),
    ),
  ],
);
