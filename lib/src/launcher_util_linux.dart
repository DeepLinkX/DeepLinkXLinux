import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

/// Launches URLs using the Linux system handler.
class LauncherUtilLinux extends LauncherUtilPlatform {
  /// Registers this class as the default instance of [LauncherUtilLinux].
  static void registerWith() {
    LauncherUtilPlatform.instance = LauncherUtilLinux();
  }

  @override
  Future<bool> launchUrl(Uri uri) async =>
      url_launcher.launchUrl(uri, mode: url_launcher.LaunchMode.externalApplication);

  @override
  Future<bool> launchAppByScheme(String scheme) async =>
      url_launcher.launchUrl(Uri.parse('$scheme://'), mode: url_launcher.LaunchMode.externalApplication);

  @override
  Future<bool> isAppInstalledByScheme(String scheme) async => url_launcher.canLaunchUrl(Uri.parse('$scheme://'));

  @override
  Future<bool> isAppInstalledByPackageName(String packageName) async {
    throw UnimplementedError('isAndroidAppInstalled() not implemented on this platform.');
  }

  @override
  Future<bool> launchAppByPackageName(String packageName) async {
    throw UnimplementedError('launchAndroidApp() not implemented on this platform.');
  }

  @override
  Future<void> launchIntent(AndroidIntentOption options) async {
    throw UnimplementedError('launchIntent() not implemented on this platform.');
  }
}
