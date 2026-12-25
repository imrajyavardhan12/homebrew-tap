cask "holdall" do
  version "0.4.0"
  sha256 "6f1a0f46785b9959aece45e9f2a7252b7500a6ecafbe647dfd9155302d341eae"

  url "https://github.com/imrajyavardhan12/holdall/releases/download/v#{version}/Holdall-#{version}.dmg"
  name "Holdall"
  desc "Drag-and-drop shelf that opens when you shake the pointer"
  homepage "https://github.com/imrajyavardhan12/holdall"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Holdall.app"

  uninstall quit: "io.github.imrajyavardhan12.Holdall"

  zap trash: [
    "~/Library/Application Scripts/io.github.imrajyavardhan12.Holdall",
    "~/Library/Application Scripts/io.github.imrajyavardhan12.Holdall.Share",
    "~/Library/Containers/io.github.imrajyavardhan12.Holdall",
    "~/Library/Containers/io.github.imrajyavardhan12.Holdall.Share",
  ]

  caveats <<~EOS
    Holdall isn't notarized by Apple, so macOS stops it the first time you open it,
    and again after each update. Click Done, open System Settings > Privacy & Security,
    scroll down, and click Open Anyway next to Holdall.
  EOS
end
