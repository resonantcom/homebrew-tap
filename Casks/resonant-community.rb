cask "resonant-community" do
  version "0.1.105"
  sha256 "b9cacb50a95249772a42f2805ca9ec4e5aaa7255818aab066af9d37ef0f0c12d"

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
