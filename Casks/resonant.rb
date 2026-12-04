cask "resonant" do
  version "0.1.107"
  sha256 "75738e3bd5e11ab7dd5863d116181b37dc48e036ce4738279243f6dc089f1073"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261204160935-arm64.dmg"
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
