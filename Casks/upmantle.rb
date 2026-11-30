cask "upmantle" do
  version "1.4.0"
  sha256 "a8e81ff7a8708761ff2b1bd9396cc76988de907e3e871f0f0c35cd289fc0e65e"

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
