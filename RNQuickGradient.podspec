require 'json'

package = JSON.parse(File.read(File.join(__dir__, 'package.json')))

Pod::Spec.new do |s|
  s.name         = "RNQuickGradient"
  s.version      = package['version']
  s.summary      = package['description']
  s.homepage     = package['homepage'] || (package['repository'] ? package['repository']['url'] : nil)
  s.homepage     = "https://github.com/react-native-quick-gradient" if s.homepage.nil? || s.homepage.empty?
  s.license      = package['license']
  s.author       = package['author'] || "Author"
  s.platforms    = { :ios => "13.4" }
  s.source       = { :git => package['repository']['url'] || "", :tag => s.version }
  s.source_files = "ios/**/*.{h,m,mm,cpp}"

  if defined?(install_modules_dependencies)
    install_modules_dependencies(s)
  else
    s.dependency "React-Core"

    if ENV['RCT_NEW_ARCH_ENABLED'] == '1'
      s.compiler_flags = '-DRCT_NEW_ARCH_ENABLED'
      s.pod_target_xcconfig = {
        'HEADER_SEARCH_PATHS' => '"$(PODS_ROOT)/Headers/Private/React-Codegen/react/renderer/components/RNQuickGradientSpec"',
        'OTHER_CPLUSPLUSFLAGS' => '-DRCT_NEW_ARCH_ENABLED',
        'CLANG_CXX_LANGUAGE_STANDARD' => 'c++20'
      }
    end
  end
end
