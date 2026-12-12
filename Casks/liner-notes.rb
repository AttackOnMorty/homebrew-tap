cask "liner-notes" do
  version "0.1.0"
  sha256 "26c6364e46e393a00b1d5332de7c0627376ab6933dfbda288923e989f6bf88a3"

  url "https://github.com/AttackOnMorty/liner-notes/releases/download/v#{version}/Liner.Notes_#{version}_universal.dmg"
  name "Liner Notes"
  desc "Reads the story behind the song playing in Spotify"
  homepage "https://github.com/AttackOnMorty/liner-notes"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Liner Notes.app"

  zap trash: [
    "~/Library/Application Support/Liner Notes",
    "~/Library/Caches/app.linernotes",
    "~/Library/Preferences/app.linernotes.plist",
    "~/Library/WebKit/app.linernotes",
  ]
end
