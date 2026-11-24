require 'json'

sdk = JSON.parse(File.read(File.join(__dir__, 'core-sdk.json')))

Pod::Spec.new do |s|

  s.name                    = "ProcivisOneCore"
  s.version                 = sdk['version']
  s.summary                 = "ONE core SDK"
  s.license                 = { :type => 'Apache-2.0', :text => File.read(File.join(__dir__, 'LICENSE')) }
  s.authors                 = { "Procivis AG (https://procivis.ch)" => "info@procivis.ch" }
  s.homepage                = "https://procivis.ch"

  s.platform                = :ios, "15.0"
  s.source                  = { :http => sdk['url'], :sha256 => sdk['sha256'] }
  s.requires_arc            = true
  s.ios.vendored_frameworks = "ios/ProcivisOneCore.xcframework", "ios/ProcivisOneCoreFFI.xcframework"

end
