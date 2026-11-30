cask "rolling" do
  version "0.1.2"
  sha256 "8f551f4bb21d340310ee157e5ab3f57df6867384fdbf77fd270188c92ea9803b"

  url "https://github.com/skyaara/rolling/releases/download/v#{version}/Rolling-#{version}.dmg",
      verified: "github.com/skyaara/rolling/"
  name "Rolling"
  desc "Record any app's window as a polished demo video"
  homepage "https://rolling.aakashreddy.com/"

  livecheck do
    url "https://rolling.aakashreddy.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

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
