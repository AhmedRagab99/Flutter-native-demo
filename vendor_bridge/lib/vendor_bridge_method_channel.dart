import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'vendor_bridge_platform_interface.dart';

/// An implementation of [VendorBridgePlatform] that uses method channels.
class MethodChannelVendorBridge extends VendorBridgePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('vendor_bridge');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
