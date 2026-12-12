cask "liner-notes" do
  version "0.1.2"
  sha256 "f63b4987b3918766ee4a7ee92d213242b82e12e27d750e8381797d93a8eb15eb"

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
