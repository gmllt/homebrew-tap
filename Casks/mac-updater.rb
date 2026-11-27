cask "mac-updater" do
  version "1.0.1"
  sha256 "3dfacc3579024e6a6dcdfd64e09863dc3cd089eb6cbed04bd6e2f9dea7dd1d86"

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
