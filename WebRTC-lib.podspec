Pod::Spec.new do |spec|

  spec.name         = "WebRTC-lib"
  spec.version      = "159.0.0"
  spec.summary      = " A community-driven distribution of up to date WebRTC framework binaries for iOS, macOS, tvOS and visionOS."
  spec.description  = <<-DESC
  This pod contains community-driven distribution of WebRTC framework binaries for iOS, macOS, tvOS and visionOS.
  All binaries in this repository are compiled from the official WebRTC source code without any modifications to the sources code or to the output binaries, except for two small patches that are needed to build for tvOS and visionOS.
  DESC

  spec.homepage     = "https://github.com/stasel/WebRTC"
  spec.license      = { :type => 'BSD', :file => 'WebRTC.xcframework/LICENSE' }
  spec.author       = "Stasel"
  spec.ios.deployment_target = '15.0'
  spec.osx.deployment_target = '12.0'
  spec.tvos.deployment_target = '17.0'
  spec.visionos.deployment_target = '1.0' if spec.respond_to?(:visionos) # CocoaPods 1.13+

  spec.source       = { :http => "https://github.com/stasel/WebRTC/releases/download/159.0.0/WebRTC-M159.xcframework.zip" }
  spec.vendored_frameworks = "WebRTC.xcframework"
  
end
