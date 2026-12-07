cask "resonant-community" do
  version "0.1.110"
  sha256 "33d504b2aded576b151b896e850fe1a128169e9db9099d5f0837db5dcbe4677f"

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
