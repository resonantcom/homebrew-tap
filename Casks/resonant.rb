cask "resonant" do
  version "0.1.119"
  sha256 "d72d2b10287e3998ab328f3ef47bfc81b1ca36e8cbc6286a6f26da57d0c9e964"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261224145932-arm64.dmg"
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
