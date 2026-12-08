cask "resonant" do
  version "0.1.112"
  sha256 "1dd81934ea5896653b623988a1427d2b46088d5436b274335ee635d4a595a3ed"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261208165404-arm64.dmg"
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
