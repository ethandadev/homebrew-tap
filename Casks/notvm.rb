cask "notvm" do
  version "0.6.1"
  sha256 "d4338073193a7d6136dedb90460b62e39cbf265693b602081adc2f6e50e84ce1"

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
