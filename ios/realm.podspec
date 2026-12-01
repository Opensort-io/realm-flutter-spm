#
# Opensort patch of realm 20.2.0: the sources moved under realm/Sources/realm
# (Swift Package Manager layout, see realm/Package.swift) and the prebuilt
# realm_dart.xcframework is kept in the package, so nothing is downloaded at
# build time. Used only if Swift Package Manager is turned off.
#
realmPackageDir = File.expand_path(__dir__)
# This works cause realm plugin is always accessed through the .symlinks directory.
project_dir = File.expand_path("../../../../", realmPackageDir)
app_dir = File.expand_path("../", project_dir)
contents = IO.read("#{app_dir}/pubspec.yaml")
match = contents.match("name:[ \r\n\t]*([a-z0-9_]*)")
bundleId = match[1]

Pod::Spec.new do |s|
  s.name                      = 'realm'
  s.version                   = '20.2.0'
  s.summary                   = 'The official Realm SDK for Flutter'
  s.description               = <<-DESC
                                    Realm is a mobile database - an alternative to SQLite and key-value stores.
                                 DESC
  s.homepage                  = 'https://realm.io'
  s.license                   = { :file => '../LICENSE' }
  s.author                    = { 'Realm' => 'help@realm.io' }
  s.source                    = { :path => '.' }
  s.source_files              = 'realm/Sources/realm/**/*.{h,m,mm}'
  s.public_header_files       = 'realm/Sources/realm/include/**/*.h'
  s.vendored_frameworks       = 'realm/realm_dart.xcframework'
  s.dependency                  'Flutter'
  s.platform                  = :ios, '13.0'
  s.compiler_flags            = "-DBUNDLE_ID='\"#{bundleId}\"'"
  s.library                   = 'c++', 'z', 'compression'
  s.pod_target_xcconfig       = { 'DEFINES_MODULE' => 'YES' }
  s.resource_bundles          = { 'realm_privacy' => [ 'realm/Sources/realm/PrivacyInfo.xcprivacy' ] }
end
