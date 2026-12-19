import 'package:go_router/go_router.dart';
import '../../features/articles/screens/article_detail_screen.dart';
import '../../features/articles/screens/articles_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/signup_screen.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/health/screens/add_medrecord_screen.dart';
import '../../features/health/screens/analytics_screen.dart';
import '../../features/health/screens/medcard_screen.dart';
import '../../features/pets/models/pet.dart';
import '../../features/pets/screens/dashboard_screen.dart';
import '../../features/pets/screens/pet_form_screen.dart';
import '../../features/pets/screens/pet_profile_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/settings_screen.dart';
import '../../features/reminders/models/reminder.dart';
import '../../features/reminders/screens/add_reminder_screen.dart';
import '../../features/reminders/screens/reminders_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // 1–5: Авторизация
    GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
    GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
    GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
    GoRoute(path: '/signup', builder: (_, _) => const SignUpScreen()),
    GoRoute(
      path: '/forgot-password',
      builder: (_, state) => ForgotPasswordScreen(initialEmail: state.extra as String?),
    ),

    // 6–8: Питомцы
    GoRoute(path: '/home', builder: (_, _) => const DashboardScreen()),
    GoRoute(
      path: '/pet/:petId',
      builder: (_, state) => PetProfileScreen(petId: state.pathParameters['petId']!),
    ),
    GoRoute(
      path: '/pet-form',
      builder: (_, state) => PetFormScreen(pet: state.extra as Pet?),
    ),

    // 9–10: Напоминания
    GoRoute(path: '/reminders', builder: (_, _) => const RemindersScreen()),
    GoRoute(
      path: '/reminders/add',
      builder: (_, state) {
        final extra = state.extra;
        return AddReminderScreen(
          initialPetId: extra is String ? extra : null,
          reminder: extra is Reminder ? extra : null,
        );
      },
    ),

    // 11–13: Здоровье и аналитика
    GoRoute(
      path: '/pet/:petId/medcard',
      builder: (_, state) => MedCardScreen(petId: state.pathParameters['petId']!),
    ),
    GoRoute(
      path: '/pet/:petId/medcard/add',
      builder: (_, state) => AddMedRecordScreen(petId: state.pathParameters['petId']!),
    ),
    GoRoute(
      path: '/pet/:petId/analytics',
      builder: (_, state) => AnalyticsScreen(petId: state.pathParameters['petId']!),
    ),

    // 14–15: Справочник
    GoRoute(path: '/articles', builder: (_, _) => const ArticlesScreen()),
    GoRoute(
      path: '/articles/:articleId',
      builder: (_, state) => ArticleDetailScreen(articleId: state.pathParameters['articleId']!),
    ),

    // 16–17: Личный кабинет и настройки
    GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen()),
    GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
  ],
);