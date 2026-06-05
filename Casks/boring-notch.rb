cask "boring-notch" do
  version "2.7.4"
  sha256 "a3d3c17da9a918f1ea73f7f506d60fb072cad27071e2c721a47fba8cfccfdf40"

  url "https://github.com/tridha643/boring.notch/releases/download/v#{version}/boringNotch.dmg"
  name "Boring Notch"
  desc "Not so boring notch that rocks (Composio / Pi fork)"
  homepage "https://github.com/tridha643/boring.notch"

  livecheck do
    url :url
    strategy :github_latest
  end

  # This fork is distributed through Homebrew, so brew is the update channel.
  # The bundled Sparkle updater still points at the upstream appcast; leaving
  # auto_updates false keeps `brew upgrade` in charge of fork releases.
  auto_updates false
  depends_on macos: ">= :sonoma"

  app "boringNotch.app"

  # The app is ad-hoc signed (no Developer ID / notarization), so strip the
  # quarantine flag on install to avoid the "unidentified developer" block.
  postflight do
    app_path = appdir/"boringNotch.app"
    next unless app_path.exist?
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", app_path]
  end

  uninstall quit: "theboringteam.boringnotch"

  zap trash: [
    "~/Library/Application Scripts/theboringteam.boringnotch/",
    "~/Library/Containers/theboringteam.boringnotch/",
  ]
end
