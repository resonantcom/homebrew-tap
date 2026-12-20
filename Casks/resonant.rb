cask "resonant" do
  version "0.1.115"
  sha256 "db4461589c216dbfd1e366e53101f703e8daa1d954443a8ae5ce45f2f7fcdcf9"

  url "https://downloads.onresonant.com/Resonant-#{version}-build-20261220174949-arm64.dmg"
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
