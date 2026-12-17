cask "notvm" do
  version "0.8.0"
  sha256 "35d3190c85889d789c3a418639145903478dda18785353516212201e1765db1f"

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
