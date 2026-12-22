cask "resonant" do
  version "0.1.117"
  sha256 "32de2dd3e25644898aa91d48a315e1612a5db38eb233a9587011458bd5cd5f19"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261222154240-arm64.dmg"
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
