import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

Future<void> init() async {
  // На Web локальные уведомления через этот плагин не инициализируем
  if (_initialized || kIsWeb) return;

  const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

  const darwinSettings = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  const linuxSettings = LinuxInitializationSettings(
    defaultActionName: 'Открыть PawTrack',
  );

  const windowsSettings = WindowsInitializationSettings(
    appName: 'PawTrack',
    appUserModelId: 'com.mirelse.pawtrack',
    guid: 'd49b0314-ee7a-4626-bf79-97cdb8a991bb',
  );

  const initSettings = InitializationSettings(
    android: androidSettings,
    iOS: darwinSettings,
    macOS: darwinSettings,
    linux: linuxSettings,
    windows: windowsSettings,
  );

try {
    await _plugin.initialize(settings: initSettings);
    _initialized = true;
  } catch (e) {
    debugPrint('Ошибка инициализации уведомлений: $e');
  }
}

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    if (kIsWeb) return;
    if (!_initialized) await init();

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'pawtrack_reminders',
        'Напоминания PawTrack',
        channelDescription: 'Уведомления о кормлении, прогулках и прививках',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );

    await _plugin.show(
  id: id,
  title: title,
  body: body,
  notificationDetails: details,
);
}
}