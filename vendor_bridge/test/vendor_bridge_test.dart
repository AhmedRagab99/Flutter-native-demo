import 'package:flutter_test/flutter_test.dart';
import 'package:vendor_bridge/vendor_bridge.dart';
import 'package:vendor_bridge/vendor_bridge_platform_interface.dart';
import 'package:vendor_bridge/vendor_bridge_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockVendorBridgePlatform
    with MockPlatformInterfaceMixin
    implements VendorBridgePlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final VendorBridgePlatform initialPlatform = VendorBridgePlatform.instance;

  test('$MethodChannelVendorBridge is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelVendorBridge>());
  });

  test('getPlatformVersion', () async {
    VendorBridge vendorBridgePlugin = VendorBridge();
    MockVendorBridgePlatform fakePlatform = MockVendorBridgePlatform();
    VendorBridgePlatform.instance = fakePlatform;

    expect(await vendorBridgePlugin.getPlatformVersion(), '42');
  });
}
