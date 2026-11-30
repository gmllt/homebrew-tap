cask "mac-updater" do
  version "1.3.1"
  sha256 "8694b961f6f216c9ad70fbbb07503108261cdb4af3fc2f3ccdf86508c96ded21"

  url "https://github.com/gmllt/upmantle/releases/download/v#{version}/Upmantle-arm64.zip"
  name "Upmantle"
  desc "Native software updater and development cache manager"
  homepage "https://github.com/gmllt/upmantle"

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
