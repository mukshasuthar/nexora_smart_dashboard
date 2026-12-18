import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettingsController extends ChangeNotifier {
  static const String _kThemeKey = 'app_theme_mode';
  static const String _kLanguageKey = 'app_language_code';
  static const String _kUserNameKey = 'user_name';
  static const String _kUserFullNameKey = 'user_full_name';
  static const String _kUserEmailKey = 'user_email';
  static const String _kUserRoleKey = 'user_role';
  static const String _kUserPhoneKey = 'user_phone';
  static const String _kPriorityEmailsKey = 'notif_priority_emails';
  static const String _kRideUpdatesKey = 'notif_ride_updates';
  static const String _kWeatherAlertsKey = 'notif_weather_alerts';
  static const String _kMusicDigestKey = 'notif_music_digest';

  SharedPreferences? _prefs;
  bool _isDisposed = false;
  bool _hasLocalChanges = false;

  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');

  // User profile details
  String _userName = 'Alex';
  String _userFullName = 'Alex Mercer';
  String _userEmail = 'alex.mercer@nexora.io';
  String _userRole = 'Product Lead • San Francisco';
  String _userPhone = '+1 (415) 890-2410';

  // Notification toggles
  bool _priorityEmails = true;
  bool _rideUpdates = true;
  bool _weatherAlerts = true;
  bool _musicDigest = false;

  AppSettingsController({SharedPreferences? prefs}) {
    _prefs = prefs;
    if (_prefs != null) {
      _loadFromPrefs(_prefs!);
    } else {
      _loadAsync();
    }
  }

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  String get userName => _userName;
  String get userFullName => _userFullName;
  String get userEmail => _userEmail;
  String get userRole => _userRole;
  String get userPhone => _userPhone;

  bool get priorityEmails => _priorityEmails;
  bool get rideUpdates => _rideUpdates;
  bool get weatherAlerts => _weatherAlerts;
  bool get musicDigest => _musicDigest;

  void _loadFromPrefs(SharedPreferences prefs) {
    final savedTheme = prefs.getString(_kThemeKey);
    if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else if (savedTheme == 'system') {
      _themeMode = ThemeMode.system;
    } else if (savedTheme == 'light') {
      _themeMode = ThemeMode.light;
    }

    final savedLang = prefs.getString(_kLanguageKey);
    if (savedLang != null && savedLang.isNotEmpty) {
      _locale = Locale(savedLang);
    }

    _userName = prefs.getString(_kUserNameKey) ?? _userName;
    _userFullName = prefs.getString(_kUserFullNameKey) ?? _userFullName;
    _userEmail = prefs.getString(_kUserEmailKey) ?? _userEmail;
    _userRole = prefs.getString(_kUserRoleKey) ?? _userRole;
    _userPhone = prefs.getString(_kUserPhoneKey) ?? _userPhone;

    _priorityEmails = prefs.getBool(_kPriorityEmailsKey) ?? _priorityEmails;
    _rideUpdates = prefs.getBool(_kRideUpdatesKey) ?? _rideUpdates;
    _weatherAlerts = prefs.getBool(_kWeatherAlertsKey) ?? _weatherAlerts;
    _musicDigest = prefs.getBool(_kMusicDigestKey) ?? _musicDigest;
  }

  Future<void> _loadAsync() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_isDisposed) return;
      _prefs = prefs;
      if (!_hasLocalChanges) {
        _loadFromPrefs(prefs);
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> _save(Future<void> Function(SharedPreferences prefs) write) async {
    try {
      final prefs = _prefs ?? await SharedPreferences.getInstance();
      _prefs = prefs;
      await write(prefs);
    } catch (_) {}
  }

  void setThemeMode(ThemeMode mode) {
    _hasLocalChanges = true;
    final value = mode == ThemeMode.dark
        ? 'dark'
        : (mode == ThemeMode.system ? 'system' : 'light');
    _save((prefs) => prefs.setString(_kThemeKey, value));
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setLocale(Locale newLocale) {
    _hasLocalChanges = true;
    _save((prefs) => prefs.setString(_kLanguageKey, newLocale.languageCode));
    if (_locale == newLocale) return;
    _locale = newLocale;
    notifyListeners();
  }

  void updateProfile({
    required String fullName,
    required String email,
    required String role,
    required String phone,
  }) {
    _hasLocalChanges = true;
    final trimmedName = fullName.trim();
    if (trimmedName.isNotEmpty) {
      _userFullName = trimmedName;
      _userName = trimmedName.split(' ').first;
    }
    if (email.trim().isNotEmpty) _userEmail = email.trim();
    if (role.trim().isNotEmpty) _userRole = role.trim();
    if (phone.trim().isNotEmpty) _userPhone = phone.trim();
    _save((prefs) async {
      await prefs.setString(_kUserNameKey, _userName);
      await prefs.setString(_kUserFullNameKey, _userFullName);
      await prefs.setString(_kUserEmailKey, _userEmail);
      await prefs.setString(_kUserRoleKey, _userRole);
      await prefs.setString(_kUserPhoneKey, _userPhone);
    });
    notifyListeners();
  }

  void setPriorityEmails(bool value) {
    _hasLocalChanges = true;
    _priorityEmails = value;
    _save((prefs) => prefs.setBool(_kPriorityEmailsKey, value));
    notifyListeners();
  }

  void setRideUpdates(bool value) {
    _hasLocalChanges = true;
    _rideUpdates = value;
    _save((prefs) => prefs.setBool(_kRideUpdatesKey, value));
    notifyListeners();
  }

  void setWeatherAlerts(bool value) {
    _hasLocalChanges = true;
    _weatherAlerts = value;
    _save((prefs) => prefs.setBool(_kWeatherAlertsKey, value));
    notifyListeners();
  }

  void setMusicDigest(bool value) {
    _hasLocalChanges = true;
    _musicDigest = value;
    _save((prefs) => prefs.setBool(_kMusicDigestKey, value));
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
