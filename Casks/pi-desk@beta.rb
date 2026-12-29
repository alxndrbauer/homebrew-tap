cask "pi-desk@beta" do
  arch arm: "arm64"

  version "0.1.0-beta.5"
  sha256 "899c02223273411caabef1ef1d3fbde8234c33967dee9bfe71de8f71a5804e1a"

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
