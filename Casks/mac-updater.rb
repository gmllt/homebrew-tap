cask "mac-updater" do
  version "1.0.0"
  sha256 "d0cc6671b4d7f7ab9347952d7e876772bc573e871eea8fc6ca86c464ddf6a67a"

  url "https://github.com/gmllt/mac-update/releases/download/v#{version}/Mac-Updater-arm64.zip"
  name "Mac Updater"
  desc "Native software updater and development cache manager"
  homepage "https://github.com/gmllt/mac-update"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mac Updater.app"
  binary "#{appdir}/Mac Updater.app/Contents/MacOS/mac-updater"

  caveats <<~EOS
    Mac Updater is signed ad hoc and is not notarized by Apple.
    Gatekeeper or your organization's policy may prevent it from opening.
    This tap does not disable quarantine or modify macOS security settings.
  EOS
end
