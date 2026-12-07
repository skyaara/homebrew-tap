cask "rolling" do
  version "1.0.2"
  sha256 "eca8e9c7dddfbbecc9737cb7f3d798d6df6efddee52dc1988c0ea35b6c596469"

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
