# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'
flutter_application_path = './flutter_module_test'
load File.join(flutter_application_path, '.ios', 'Flutter', 'podhelper.rb')


target 'Flutter_test_ios' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for Flutter_test_ios
  install_all_flutter_pods(flutter_application_path)

  target 'Flutter_test_iosTests' do
    inherit! :search_paths
    # Pods for testing
#      install_all_flutter_pods(flutter_application_path)

  end

  target 'Flutter_test_iosUITests' do
    # Pods for testing
#      install_all_flutter_pods(flutter_application_path)

  end
  post_install do |installer|
  flutter_post_install(installer) if defined?(flutter_post_install)
end

end
