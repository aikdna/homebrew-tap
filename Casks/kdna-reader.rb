cask "kdna-reader" do
  version "0.3.9,35"
  sha256 "ee764d6f861092eeffb205d057cbd5fdee458219862aed08aad66bd52c28e768"

  url "https://github.com/aikdna/kdna-reader-releases/releases/download/v#{version.csv.first}-build#{version.csv.second}/KDNA-Reader-#{version.csv.first}-build#{version.csv.second}-arm64.zip"
  name "KDNA Reader"
  desc "Read-only viewer and topology inspector for .kdna judgment assets"
  homepage "https://aikdna.com/en/downloads"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-build(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on arch: :arm64
  depends_on :macos

  app "KDNA Reader.app"

  zap trash: [
    "~/Library/Application Support/private.kdna.reader",
    "~/Library/Caches/private.kdna.reader",
    "~/Library/Preferences/private.kdna.reader.plist",
    "~/Library/Saved Application State/private.kdna.reader.savedState",
  ]
end
