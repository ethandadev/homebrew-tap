cask "notvm" do
  version "1.5.0"
  sha256 "d07ea46c6a67a5c38719161547cbac541c278ab24c78f1e4a3c680374c74d4aa"

  url "https://github.com/ethandadev/notvm/releases/download/v#{version}/notvm-#{version}.dmg"
  name "notvm"
  desc "Virtual machines for Linux and Windows that look like real laptops"
  homepage "https://notvm.ethandadev.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "notvm.app"
  binary "#{appdir}/notvm.app/Contents/Helpers/notvm"

  # Machines and their disks are moved to the Trash, not deleted.
  zap trash: [
    "~/Library/Application Support/notvm",
    "~/Library/Preferences/dev.ethanda.notvm.plist",
    "~/Library/Saved Application State/dev.ethanda.notvm.savedState",
  ]
end
