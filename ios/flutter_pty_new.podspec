#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_pty_new.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flutter_pty_new'
  s.version          = '0.0.1'
  s.summary          = 'A new Flutter FFI plugin project.'
  s.description      = <<-DESC
A new Flutter FFI plugin project.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }

  # This will ensure the source files in flutter_pty_new/Sources are included
  # in the native builds of apps using this FFI plugin. These sources are
  # shared with the Swift package in flutter_pty_new/Package.swift. Podspec
  # does not support relative paths, so they contain a forwarder C file that
  # relatively imports `../src/*` so that the C sources can be shared among all
  # target platforms.
  s.source           = { :path => '.' }
  s.source_files = 'flutter_pty_new/Sources/flutter_pty_new/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '9.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
