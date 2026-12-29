cask "pi-desk@beta" do
  arch arm: "arm64"

  version "0.1.0-beta.6"
  sha256 "499d8b382dbf1bfdd12d44a779e0f117ac4bef7ad47b6c837b5bf279e89fea76"

  url "https://github.com/alxndrbauer/pi-desk/releases/download/v#{version}/Pi-Desk-macos-#{arch}.zip",
      verified: "github.com/alxndrbauer/pi-desk/"
  name "Pi-Desk Beta"
  desc "Native local-first Raspberry Pi and Linux server manager over SSH (Beta)"
  homepage "https://pidesk.alxnd.dev/"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"
  conflicts_with cask: "pi-desk"

  app "Pi-Desk.app"

  caveats <<~EOS
    Pi-Desk is currently ad-hoc signed without Apple notarization.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/Pi-Desk.app
    Or install directly with:
      brew install --cask --no-quarantine alxndrbauer/tap/pi-desk@beta
  EOS

  zap trash: [
    "~/Library/Application Support/PiDesk",
    "~/Library/Preferences/dev.pidesk.app.plist",
  ]
end
