import 'package:shared_preferences/shared_preferences.dart';

enum AlertSeverity { none, low, critical }

class NotificationPreferences {
  const NotificationPreferences({
    this.lowBalanceEnabled = true,
    this.lowBalanceThreshold = 500,
    this.criticalBalanceEnabled = true,
    this.criticalBalanceThreshold = 200,
    this.tripAlertsEnabled = true,
    this.rechargeAlertsEnabled = true,
  });

  final bool lowBalanceEnabled;
  final double lowBalanceThreshold;
  final bool criticalBalanceEnabled;
  final double criticalBalanceThreshold;
  final bool tripAlertsEnabled;
  final bool rechargeAlertsEnabled;

  NotificationPreferences copyWith({
    bool? lowBalanceEnabled,
    double? lowBalanceThreshold,
    bool? criticalBalanceEnabled,
    double? criticalBalanceThreshold,
    bool? tripAlertsEnabled,
    bool? rechargeAlertsEnabled,
  }) {
    return NotificationPreferences(
      lowBalanceEnabled: lowBalanceEnabled ?? this.lowBalanceEnabled,
      lowBalanceThreshold: lowBalanceThreshold ?? this.lowBalanceThreshold,
      criticalBalanceEnabled: criticalBalanceEnabled ?? this.criticalBalanceEnabled,
      criticalBalanceThreshold: criticalBalanceThreshold ?? this.criticalBalanceThreshold,
      tripAlertsEnabled: tripAlertsEnabled ?? this.tripAlertsEnabled,
      rechargeAlertsEnabled: rechargeAlertsEnabled ?? this.rechargeAlertsEnabled,
    );
  }
}

class LocalNotificationItem {
  const LocalNotificationItem({
    required this.title,
    required this.body,
    required this.severity,
    required this.timestamp,
  });

  final String title;
  final String body;
  final AlertSeverity severity;
  final String timestamp;
}

/// Offline-first notification preferences and local alert dispatcher.
class NotificationService {
  static const _kLowEnabled = 'notif_low_enabled';
  static const _kLowThreshold = 'notif_low_threshold';
  static const _kCriticalEnabled = 'notif_critical_enabled';
  static const _kCriticalThreshold = 'notif_critical_threshold';
  static const _kTripEnabled = 'notif_trip_enabled';
  static const _kRechargeEnabled = 'notif_recharge_enabled';

  Future<NotificationPreferences> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    return NotificationPreferences(
      lowBalanceEnabled: prefs.getBool(_kLowEnabled) ?? true,
      lowBalanceThreshold: prefs.getDouble(_kLowThreshold) ?? 500,
      criticalBalanceEnabled: prefs.getBool(_kCriticalEnabled) ?? true,
      criticalBalanceThreshold: prefs.getDouble(_kCriticalThreshold) ?? 200,
      tripAlertsEnabled: prefs.getBool(_kTripEnabled) ?? true,
      rechargeAlertsEnabled: prefs.getBool(_kRechargeEnabled) ?? true,
    );
  }

  Future<void> savePreferences(NotificationPreferences p) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kLowEnabled, p.lowBalanceEnabled);
    await prefs.setDouble(_kLowThreshold, p.lowBalanceThreshold);
    await prefs.setBool(_kCriticalEnabled, p.criticalBalanceEnabled);
    await prefs.setDouble(_kCriticalThreshold, p.criticalBalanceThreshold);
    await prefs.setBool(_kTripEnabled, p.tripAlertsEnabled);
    await prefs.setBool(_kRechargeEnabled, p.rechargeAlertsEnabled);
  }

  AlertSeverity evaluateBalance(double balance, NotificationPreferences p) {
    if (p.criticalBalanceEnabled && balance <= p.criticalBalanceThreshold) {
      return AlertSeverity.critical;
    }
    if (p.lowBalanceEnabled && balance < p.lowBalanceThreshold) {
      return AlertSeverity.low;
    }
    return AlertSeverity.none;
  }

  LocalNotificationItem buildBalanceAlert(
    double balance,
    NotificationPreferences p,
  ) {
    final severity = evaluateBalance(balance, p);
    final now = TimeOfDayLabel.now();
    if (severity == AlertSeverity.critical) {
      return LocalNotificationItem(
        title: 'Critical FASTag balance',
        body:
            'Balance ₹${balance.toStringAsFixed(0)} is at or below ₹${p.criticalBalanceThreshold.toStringAsFixed(0)}. Recharge immediately to avoid penalties.',
        severity: severity,
        timestamp: now,
      );
    }
    if (severity == AlertSeverity.low) {
      return LocalNotificationItem(
        title: 'Low FASTag balance warning',
        body:
            'Balance ₹${balance.toStringAsFixed(0)} is below your ₹${p.lowBalanceThreshold.toStringAsFixed(0)} threshold.',
        severity: severity,
        timestamp: now,
      );
    }
    return LocalNotificationItem(
      title: 'FASTag balance healthy',
      body: 'Current balance ₹${balance.toStringAsFixed(0)} is above your alert thresholds.',
      severity: AlertSeverity.none,
      timestamp: now,
    );
  }
}

class TimeOfDayLabel {
  static String now() {
    final dt = DateTime.now();
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }
}
