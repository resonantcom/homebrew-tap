cask "resonant" do
  version "0.1.106"
  sha256 "37fbc5a8d55c86c4d4d7fb6021f68dacb4b2df0c2ba03ba7cdd5aee238ca446d"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261204140647-arm64.dmg"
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
