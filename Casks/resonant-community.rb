cask "resonant-community" do
  version "0.1.108"
  sha256 "568d34bcca734fc82beccad9919c37c4ae182352803cfd0dc03733ae43013488"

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
