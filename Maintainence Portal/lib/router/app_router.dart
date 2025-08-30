import 'package:go_router/go_router.dart';
import '../screens/login_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/plant_profile_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/work_orders_screen.dart';
import '../screens/notification_detail_screen.dart';
import '../screens/work_order_detail_screen.dart';
import '../services/auth_service.dart';

class AppRouter {
  static final _authService = AuthService();

  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    redirect: (context, state) async {
      final isLoggedIn = await _authService.isLoggedIn();
      final isLoginRoute = state.fullPath == '/login';

      if (!isLoggedIn && !isLoginRoute) {
        return '/login';
      }
      
      if (isLoggedIn && isLoginRoute) {
        return '/dashboard';
      }
      
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/plant-profile',
        builder: (context, state) => const PlantProfileScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/work-orders',
        builder: (context, state) => const WorkOrdersScreen(),
      ),
      GoRoute(
        path: '/notification-detail/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return NotificationDetailScreen(notificationId: id);
        },
      ),
      GoRoute(
        path: '/work-order-detail/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return WorkOrderDetailScreen(workOrderId: id);
        },
      ),
    ],
  );
}
