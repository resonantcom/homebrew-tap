cask "resonant" do
  version "0.1.109"
  sha256 "c72171c4964b9e78d718174654a30233e308e628bc82e6d20d05d23b80d9d3f5"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261207060650-arm64.dmg"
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
