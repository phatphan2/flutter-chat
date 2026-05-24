import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/providers/auth_provider.dart';
import '../app/presentation/layout/responsive_layout.dart';
import '../features/chat/presentation/screens/desktop_chat_screen.dart';
import '../features/chat/presentation/screens/mobile_chat_screen.dart';
import '../features/chat/presentation/screens/mobile_conversation_screen.dart';

part 'router.g.dart';

@riverpod
GoRouter router(Ref ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      if (authState.isLoading) return null;

      final isAuth = authState.value != null;
      final isLoggingIn = state.uri.path == '/login';

      if (!isAuth && !isLoggingIn) return '/login';
      if (isAuth && isLoggingIn) return '/home';

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const ResponsiveLayout(
          mobileLayout: MobileChatScreen(),
          desktopLayout: DesktopChatScreen(),
        ),
      ),
      GoRoute(
        path: '/chat/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return MobileConversationScreen(conversationId: id);
        },
      ),
    ],
  );
}
