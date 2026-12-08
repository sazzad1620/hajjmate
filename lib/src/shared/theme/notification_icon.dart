import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:hajjmate/src/shared/theme/app_colors.dart';

// Without this the background services show the app icon as a white blob.
const NotificationIcon serviceNotificationIcon = NotificationIcon(
  metaDataName: 'com.sazzad.hajjmate.NOTIFICATION_ICON',
  backgroundColor: AppColors.primary,
);
