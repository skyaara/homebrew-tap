cask "rolling" do
  version "1.0.4"
  sha256 "26f79fe82eedf2c34356e424cff5c8299c4fa2581b4254486ecd4484fe7edfd1"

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
