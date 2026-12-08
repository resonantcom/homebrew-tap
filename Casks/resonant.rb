cask "resonant" do
  version "0.1.113"
  sha256 "d488115848e067abda7570115a6f7d6f3e0a2b8c893f7a130e8ca06214546d7a"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261208175514-arm64.dmg"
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
