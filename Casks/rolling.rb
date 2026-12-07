cask "rolling" do
  version "1.0.0"
  sha256 "51aa618edbc30cb8fc4db01a2f4ddfbc1d37fa9f01676c92e5f59a0725a78d78"

  url "https://github.com/skyaara/rolling/releases/download/v#{version}/Rolling-#{version}.dmg"
  name "Rolling"
  desc "Record any app's window as a polished demo video"
  homepage "https://rolling.aakashreddy.com/"

  livecheck do
    url "https://rolling.aakashreddy.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Rolling.app"
  binary "#{appdir}/Rolling.app/Contents/MacOS/rolling"

  zap trash: [
    "~/.rolling",
    "~/Library/Application Support/Rolling",
    "~/Library/Caches/video.rolling.mac",
    "~/Library/HTTPStorages/video.rolling.mac",
    "~/Library/Preferences/video.rolling.mac.plist",
    "~/Library/Saved Application State/video.rolling.mac.savedState",
  ]
end
