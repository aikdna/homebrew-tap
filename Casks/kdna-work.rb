cask "kdna-work" do
  version "0.2.2"
  sha256 "e48d9e0945a3dab38bbe0d5ae6f1c2793f12a0d1c60f7cfde3e3f83023345d35"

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
