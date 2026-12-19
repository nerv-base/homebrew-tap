cask "mytoken" do
  version "0.6.3"
  sha256 "495e0d7e56a51632e1ed6cc55f897ffd831199927003da72b95da8649eee8046"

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
