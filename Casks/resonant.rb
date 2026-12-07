cask "resonant" do
  version "0.1.110"
  sha256 "d92528d8c2b52dc634d7927b2ee18431c365ccb853f705806917d0d7af6a88e0"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261207212834-arm64.dmg"
  name "Resonant"
  desc "Voice-first productivity app for macOS"
  homepage "https://onresonant.com"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Resonant.app"

  zap trash: [
    "~/Library/Application Support/Resonant",
    "~/Library/Caches/com.resonance.resonant",
    "~/Library/Preferences/com.resonance.resonant.plist",
  ]
end
