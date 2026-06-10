import 'package:go_router/go_router.dart';
import 'package:tp1_login_contreras/screens/login_screen.dart';
import 'package:tp1_login_contreras/screens/home_screen.dart';
import 'package:tp1_login_contreras/screens/resultados_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/resultados',
      builder: (context, state) {
        // Recibimos los datos extra que mandamos desde HomeScreen
        final datos = state.extra as Map<String, dynamic>;
        return ResultadosScreen(datos: datos);
      },
    ),
  ],
);