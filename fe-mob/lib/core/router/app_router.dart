import 'package:go_router/go_router.dart';
import '../../widgets/app_scaffold.dart';
import '../../features/home/home_screen.dart';
import '../../features/scanner/scanner_screen.dart';
import '../../features/scanner/ocr_review_screen.dart';
import '../../features/work_orders/work_orders_screen.dart';
import '../../features/work_orders/work_order_detail_screen.dart';
import '../../features/issues/report_issue_screen.dart';
import '../../features/profile/profile_screen.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      ShellRoute(
        builder: (context, state, child) => AppScaffold(child: child),
        routes: [
          GoRoute(
            path: '/',
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/work-orders',
            name: 'work-orders',
            builder: (context, state) => const WorkOrdersScreen(),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/scanner',
        name: 'scanner',
        builder: (context, state) => const ScannerScreen(),
      ),
      GoRoute(
        path: '/scanner/review',
        name: 'scanner-review',
        builder: (context, state) => const OcrReviewScreen(),
      ),
      GoRoute(
        path: '/work-orders/:id',
        name: 'work-order-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return WorkOrderDetailScreen(workOrderId: id);
        },
      ),
      GoRoute(
        path: '/issues/report',
        name: 'report-issue',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return ReportIssueScreen(
            operationId: extra?['operationId'] as String?,
          );
        },
      ),
    ],
  );
}
