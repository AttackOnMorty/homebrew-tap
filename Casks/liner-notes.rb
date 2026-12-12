cask "liner-notes" do
  version "0.1.1"
  sha256 "16b4c7a39c5cc84ffbf76858807755332862a90014824461810f5183056bea59"

  url "https://github.com/AttackOnMorty/liner-notes/releases/download/v#{version}/Liner.Notes_#{version}_universal.dmg"
  name "Liner Notes"
  desc "Reads the story behind the song playing in Spotify"
  homepage "https://github.com/AttackOnMorty/liner-notes"

  auto_updates true
  depends_on macos: :ventura

  app "Liner Notes.app"

  zap trash: [
    "~/Library/Application Support/Liner Notes",
    "~/Library/Caches/app.linernotes",
    "~/Library/Preferences/app.linernotes.plist",
    "~/Library/WebKit/app.linernotes",
  ]
end
