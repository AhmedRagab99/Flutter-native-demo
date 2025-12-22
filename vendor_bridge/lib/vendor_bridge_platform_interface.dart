import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'vendor_bridge_method_channel.dart';

abstract class VendorBridgePlatform extends PlatformInterface {
  /// Constructs a VendorBridgePlatform.
  VendorBridgePlatform() : super(token: _token);

  static final Object _token = Object();

  static VendorBridgePlatform _instance = MethodChannelVendorBridge();

  /// The default instance of [VendorBridgePlatform] to use.
  ///
  /// Defaults to [MethodChannelVendorBridge].
  static VendorBridgePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [VendorBridgePlatform] when
  /// they register themselves.
  static set instance(VendorBridgePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
