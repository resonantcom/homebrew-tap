cask "resonant" do
  version "0.1.114"
  sha256 "b46948196e8d10d08b17964fcf413fcd0235558ac676dd7d197f7d0b8203f0b5"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261218231846-arm64.dmg"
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
