cask "notvm" do
  version "0.6.0"
  sha256 "635156219cb47268309f7349e920efbe41fbe6f3165ec963dbe7ef7184728f3a"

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
