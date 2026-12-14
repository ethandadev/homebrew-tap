cask "notvm" do
  version "0.6.2"
  sha256 "c35f66d9b61353e5118cd236d4b46696cb3780676b8d1c80a0fce05a05d9f2f2"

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
