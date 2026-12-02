abstract class NotificationSettingsStates {}

class NotificationSettingsInitialState extends NotificationSettingsStates {}

class NotificationSettingsChangedState extends NotificationSettingsStates {}

// المستخدم رفض إذن الإشعارات
class NotificationSettingsPermissionDeniedState
    extends NotificationSettingsStates {}
