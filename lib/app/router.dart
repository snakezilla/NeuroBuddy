import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/routine_coach/presentation/routine_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        name: RoutineScreen.routeName,
        builder: (BuildContext context, GoRouterState state) {
          return const RoutineScreen();
        },
      ),
    ],
  );
});
