cask "mytoken" do
  version "0.6.2"
  sha256 "a19b4db9b0f2008eb3c61c7aa818e991553bfbab6755de09021335b0312c087e"

  url "https://github.com/nerv-base/mytoken/releases/download/v#{version}/mytoken-#{version}-darwin-universal.dmg"
  name "MyToken!!!!!"
  desc "Local spend and plan-quota dashboard for AI coding tools"
  homepage "https://github.com/nerv-base/mytoken"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "mytoken.app"
  binary "#{appdir}/mytoken.app/Contents/MacOS/mytoken"

  uninstall quit: "dev.zzstar.mytoken"

  zap trash: [
    "~/Library/Application Support/MyToken",
    "~/Library/Caches/dev.zzstar.mytoken",
    "~/Library/Preferences/dev.zzstar.mytoken.plist",
    "~/Library/Saved Application State/dev.zzstar.mytoken.savedState",
  ]
end
