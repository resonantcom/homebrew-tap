cask "resonant" do
  version "0.1.105"
  sha256 "15e8700239f7956b7f2ff0caee0a3e09d13c054f2d6c7add2b6b82d317305aaa"

  url "https://downloads.onresonant.com/Resonant-0.1.105-build-20261203232858-arm64.dmg"
  name "Resonant"
  desc "Voice-first productivity app for macOS"
  homepage "https://onresonant.com"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Resonant.app"

  zap trash: [
    "~/Library/Application Support/Resonant",
    "~/Library/Caches/com.resonance.resonant",
    "~/Library/Preferences/com.resonance.resonant.plist",
  ]
end
