cask "kdna-work" do
  version "0.3.0"
  sha256 "9b8f1ddbbbc660bcbad91ca95cec62b03b46860bfdcba8ef05d21761475c235d"

  url "https://dl.aikdna.com/work/#{version}/kdna-work_#{version}_aarch64.dmg"
  name "KDNA Work"
  desc "Open-source desktop workstation for .kdna judgment assets"
  homepage "https://kdnawork.com/"

  livecheck do
    url "https://dl.aikdna.com/work/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "KDNA Work.app"

  zap trash: [
    "~/Library/Application Support/com.aikdna.kdnawork",
    "~/Library/Caches/com.aikdna.kdnawork",
    "~/Library/Preferences/com.aikdna.kdnawork.plist",
    "~/Library/Saved Application State/com.aikdna.kdnawork.savedState",
    "~/Library/WebKit/com.aikdna.kdnawork",
  ]
end
