Pod::Spec.new do |s|

  s.name                    = "ProcivisOneCore"
  s.version                 = "1.141461.0"
  s.summary                 = "ONE core SDK"
  s.license                 = { :type => 'Apache-2.0', :file => 'LICENSE' }
  s.authors                 = { "Procivis AG (https://procivis.ch)" => "info@procivis.ch" }
  s.homepage                = "https://procivis.ch"

  s.platform                = :ios, "13.0"
  s.source                  = {
    :http => "https://onesdk.blob.core.windows.net/core-sdk/141461/ios/deploy.zip",
    :sha256 => 'a4482f6d67a360653a46bb977c8365701530b2cb0283ca09c091503f62c3a19a',
  }
  s.requires_arc            = true
  s.ios.vendored_frameworks = "ios/ProcivisOneCore.xcframework", "ios/ProcivisOneCoreFFI.xcframework"

end
