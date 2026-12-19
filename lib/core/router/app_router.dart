import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // 1–5: Авторизация
    GoRoute(path: '/splash', builder: (_, __) => const _StubScreen('1. Splash Screen', nextRoute: '/onboarding')),
    GoRoute(path: '/onboarding', builder: (_, __) => const _StubScreen('2. Onboarding', nextRoute: '/login')),
    GoRoute(path: '/login', builder: (_, __) => const _StubScreen('3. Login', nextRoute: '/home')),
    GoRoute(path: '/signup', builder: (_, __) => const _StubScreen('4. Sign Up', nextRoute: '/home')),
    GoRoute(path: '/forgot-password', builder: (_, state) => _StubScreen('5. Reset Password (${state.extra ?? ""})')),

    // 6–8: Питомцы
    GoRoute(path: '/home', builder: (_, __) => const _StubScreen('6. Dashboard', nextRoute: '/pet/1')),
    GoRoute(
      path: '/pet/:petId',
      builder: (_, state) => _StubScreen('7. Профиль питомца #${state.pathParameters['petId']}', nextRoute: '/pet/${state.pathParameters['petId']}/medcard'),
    ),
    GoRoute(path: '/pet-form', builder: (_, state) => _StubScreen('8. Добавить/изменить питомца (${state.extra ?? "новый"})')),

    // 9–10: Напоминания
    GoRoute(path: '/reminders', builder: (_, __) => const _StubScreen('9. Календарь напоминаний', nextRoute: '/reminders/add')),
    GoRoute(path: '/reminders/add', builder: (_, state) => _StubScreen('10. Новое напоминание (petId: ${state.extra})')),

    // 11–13: Здоровье и аналитика
    GoRoute(path: '/pet/:petId/medcard', builder: (_, state) => _StubScreen('11. Медкарта #${state.pathParameters['petId']}')),
    GoRoute(path: '/pet/:petId/medcard/add', builder: (_, state) => _StubScreen('12. Новая медзапись #${state.pathParameters['petId']}')),
    GoRoute(path: '/pet/:petId/analytics', builder: (_, state) => _StubScreen('13. График веса #${state.pathParameters['petId']}')),

    // 14–15: Справочник
    GoRoute(path: '/articles', builder: (_, __) => const _StubScreen('14. Справочник статей', nextRoute: '/articles/1')),
    GoRoute(path: '/articles/:articleId', builder: (_, state) => _StubScreen('15. Статья #${state.pathParameters['articleId']}')),

    // 16–17: Личный кабинет и настройки
    GoRoute(path: '/profile', builder: (_, __) => const _StubScreen('16. Личный кабинет', nextRoute: '/settings')),
    GoRoute(path: '/settings', builder: (_, __) => const _StubScreen('17. Настройки')),
  ],
);

class _StubScreen extends StatelessWidget {
  final String title;
  final String? nextRoute;
  const _StubScreen(this.title, {this.nextRoute});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: nextRoute == null
            ? Text(title)
            : FilledButton(
                onPressed: () => context.push(nextRoute!),
                child: Text('Перейти к $nextRoute'),
              ),
      ),
    );
  }
}