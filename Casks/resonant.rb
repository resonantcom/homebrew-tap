cask "resonant" do
  version "0.1.108"
  sha256 "99e6d8e3cf9b9eadacea15abe11fad94362df4d2486e1ecc7ebd199e634b1e87"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261205212631-arm64.dmg"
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
