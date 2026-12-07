cask "resonant-community" do
  version "0.1.109"
  sha256 "2164e1fbe2a946ece5d6c875998de85b9a2d39194446f2ad0577b2706024f3b3"

  url "https://github.com/tohmsc/resonant-community/releases/download/v#{version}/Resonant-Community-#{version}-arm64.dmg"
  name "Resonant Community"
  desc "Resonant (Open Source STT) — local-first dictation and meeting transcription for macOS"
  homepage "https://github.com/tohmsc/resonant-community"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Resonant Community.app"

  zap trash: [
    "~/Library/Application Support/Resonant Community",
    "~/Library/Caches/org.resonant.community",
    "~/Library/Preferences/org.resonant.community.plist",
  ]
end
