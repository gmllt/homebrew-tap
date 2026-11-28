cask "mac-updater" do
  version "1.2.0"
  sha256 "9ec7fef756a8604928a794af877835d81b3b762606225e454ab903b7a4e845f3"

  url "https://github.com/gmllt/mac-update/releases/download/v#{version}/Upmantle-arm64.zip"
  name "Upmantle"
  desc "Native software updater and development cache manager"
  homepage "https://github.com/gmllt/mac-update"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Upmantle.app"
  binary "#{appdir}/Upmantle.app/Contents/MacOS/upmantle"
  binary "#{appdir}/Upmantle.app/Contents/MacOS/upmantle", target: "mac-updater"

  caveats <<~EOS
    Upmantle is signed ad hoc and is not notarized by Apple.
    Gatekeeper or your organization's policy may prevent it from opening.
    This tap does not disable quarantine or modify macOS security settings.
  EOS
end
