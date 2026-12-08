cask "resonant" do
  version "0.1.111"
  sha256 "56235ed4823c185bceec18e8a0aefdc015b1181e4dd9c1759c27dceba218b1eb"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261208081346-arm64.dmg"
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
