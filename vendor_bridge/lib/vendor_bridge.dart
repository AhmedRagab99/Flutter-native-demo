
import 'vendor_bridge_platform_interface.dart';

class VendorBridge {
  Future<String?> getPlatformVersion() {
    return VendorBridgePlatform.instance.getPlatformVersion();
  }
}
