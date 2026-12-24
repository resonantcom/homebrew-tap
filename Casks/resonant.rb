cask "resonant" do
  version "0.1.118"
  sha256 "23a53b19df8871233d48bee3129fcd7f784d5996de7c26a22fb13e73f96ee9aa"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261224091633-arm64.dmg"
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
