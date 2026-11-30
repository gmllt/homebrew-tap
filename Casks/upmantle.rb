cask "upmantle" do
  version "1.4.1"
  sha256 "851c3710188f2754b98e2815077b041ba94700cac9d9ce0fa12d7808e6e87b90"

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
