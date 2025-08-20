import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:qlevar_router/qlevar_router.dart';

import 'consent.service.dart';

/// Created by Balaji Malathi on 4/22/2025 at 16:30.
///
/*
AwesomeNotifications().initialize(
  null,
  [
    NotificationChannel(
      channelKey: 'daily_reminder',
      channelName: 'Daily Reminder',
      channelDescription: 'Daily logging reminder for Kuber',
      importance: NotificationImportance.High,
    ),
    NotificationChannel(
      channelKey: 'budget_alerts',
      channelName: 'Budget Alerts',
      channelDescription: 'Alert when budget thresholds are hit',
      importance: NotificationImportance.Max,
    ),
    NotificationChannel(
      channelKey: 'goal_updates',
      channelName: 'Goal Updates',
      channelDescription: 'Savings goal milestones and progress',
      importance: NotificationImportance.Default,
    ),
    NotificationChannel(
      channelKey: 'insights_summary',
      channelName: 'Weekly Insights',
      channelDescription: 'Insight summary for your spend habits',
      importance: NotificationImportance.Default,
    ),
    NotificationChannel(
      channelKey: 'file_imports',
      channelName: 'File Import Status',
      channelDescription: 'Shows status of import tasks',
      importance: NotificationImportance.Low,
    ),
    NotificationChannel(
      channelKey: 'background_sms',
      channelName: 'SMS Sync',
      channelDescription: 'Captures new SMS in background',
      importance: NotificationImportance.Low,
    ),
    NotificationChannel(
      channelKey: 'smart_tips',
      channelName: 'Smart Tips',
      channelDescription: 'Intelligent suggestions for you',
      importance: NotificationImportance.Default,
    ),
  ],
);
* */
class NotificationService {
  static const int _dailyExpenseId = 101;
  static const String _dailyExpenseChannel = 'expense_reminder_channel';

  static final NotificationService instance = NotificationService._internal();

  NotificationService._internal();

  Future<void> initialize() async {
    var consents = await ConsentService.instance.getAllConsents();

    // If notification permission is not there
    if (!consents["notifications"]!) {
      return;
    }

    await AwesomeNotifications().initialize(null, [
      NotificationChannel(
        channelKey: 'basic_channel',
        channelName: 'Basic Notifications',
        channelDescription: 'Used for general notifications',
        importance: NotificationImportance.High,
      ),
      NotificationChannel(
        channelKey: 'action_channel',
        channelName: 'Action Buttons',
        channelDescription: 'Notifications with actions',
        importance: NotificationImportance.High,
      ),
      NotificationChannel(
        channelKey: 'reply_channel',
        channelName: 'Reply Notifications',
        channelDescription: 'Notifications with text reply',
        importance: NotificationImportance.High,
      ),
      NotificationChannel(
        channelKey: 'image_channel',
        channelName: 'Image Notifications',
        channelDescription: 'Notifications with big images',
        importance: NotificationImportance.High,
      ),
      NotificationChannel(
        channelKey: 'expense_reminder_channel',
        channelName: 'Expense Reminders',
        channelDescription: 'Reminds users to record daily expenses',
        importance: NotificationImportance.High,
        channelShowBadge: true,
      ),
    ], debug: true);

    _setupListeners();
  }

  void _setupListeners() {
    AwesomeNotifications().setListeners(
      onActionReceivedMethod: (receivedAction) async {
        final payload = receivedAction.payload ?? {};
        final channelKey = receivedAction.channelKey;
        final buttonPressed = receivedAction.buttonKeyPressed; // For button
        final userInput = receivedAction.actionType; // For text replies

        switch (channelKey) {
          case _dailyExpenseChannel:
            _handleDailyExpenseReminder(payload, buttonPressed);
          default:
            break;
        }
      },

      onNotificationCreatedMethod: (event) async {
        debugPrint('Notification created: ${event.toMap()}');
      },

      onNotificationDisplayedMethod: (event) async {
        debugPrint('Notification displayed: ${event.toMap()}');
      },

      onDismissActionReceivedMethod: (event) async {
        debugPrint('Notification dismissed: ${event.toMap()}');
      },
    );
  }

  Future<void> showBasicNotification({
    required String title,
    required String body,
    Map<String, String>? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        channelKey: 'basic_channel',
        title: title,
        body: body,
        payload: payload,
      ),
    );
  }

  Future<void> showImageNotification({
    required String title,
    required String body,
    required String imageUrl,
    Map<String, String>? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        channelKey: 'image_channel',
        title: title,
        body: body,
        bigPicture: imageUrl,
        notificationLayout: NotificationLayout.BigPicture,
        payload: payload,
      ),
    );
  }

  Future<void> showActionNotification({
    required String title,
    required String body,
    Map<String, String>? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        channelKey: 'action_channel',
        title: title,
        body: body,
        payload: payload,
      ),
      actionButtons: [
        NotificationActionButton(key: 'ACCEPT', label: 'Accept'),
        NotificationActionButton(
          key: 'DECLINE',
          label: 'Decline',
          isDangerousOption: true,
        ),
      ],
    );
  }

  Future<void> showReplyNotification({
    required String title,
    required String body,
    Map<String, String>? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        channelKey: 'reply_channel',
        title: title,
        body: body,
        payload: payload,
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'REPLY',
          label: 'Reply',
          requireInputText: true,
        ),
      ],
    );
  }

  Future<void> scheduleDailyExpenseReminder({
    required int hour,
    required int minute,
    required String title,
    required String body,
    Map<String, String>? payload,
  }) async {
    // Cancel existing
    await cancelExpenseReminder();

    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: _dailyExpenseId,
        channelKey: _dailyExpenseChannel,
        title: title,
        body: body,
        payload: payload,
      ),
      schedule: NotificationCalendar(
        hour: hour,
        minute: minute,
        second: 0,
        millisecond: 0,
        repeats: true,
        timeZone: await AwesomeNotifications().getLocalTimeZoneIdentifier(),
      ),
      actionButtons: [
        NotificationActionButton(key: 'YES', label: 'Done!'),
        NotificationActionButton(
          key: 'NO',
          label: 'Log Now!',
          isDangerousOption: true,
        ),
      ],
    );
  }

  Future<void> cancelExpenseReminder() async {
    try {
      await AwesomeNotifications().cancel(_dailyExpenseId);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<bool> isNotificationLaunchedApp() async {
    final receivedAction = await AwesomeNotifications()
        .getInitialNotificationAction(removeFromActionEvents: true);
    if (receivedAction != null) {
      final payload = receivedAction.payload;
      if (payload != null) {
        // Handle initial navigation
        final targetRoute = payload['route'];
        if (targetRoute != null) {
          QR.to(targetRoute);
        }

        // Trigger callback
        return true;
      }
    }
    return false;
  }

  void _handleDailyExpenseReminder(
    Map<String, String?> payload,
    String buttonPressed,
  ) {
    if (buttonPressed == 'YES') {
      // User marked it as done
      print("✅ User confirmed expense logging");
    } else if (buttonPressed == 'NO') {
      // User tapped "Log Now!"
      print("📲 User wants to log now");

      // You can launch the app or navigate to the logging screen
      // You may use a custom method here if the app is in the foreground
    } else {
      // Notification tapped, but not action buttons
      print("🔔 Expense reminder notification tapped");
    }
  }
}
