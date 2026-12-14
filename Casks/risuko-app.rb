cask "risuko-app" do
  version "2.0.5"

  on_arm do
    sha256 "254ab663e30cae18f6fa2adab69a48309fc67d2fcf9811289bc3457bdfdeb6cb"

    url "https://github.com/yuemiyuki/risuko/releases/download/v#{version}/Risuko_#{version}_darwin_arm64.dmg"
  end
  on_intel do
    sha256 "bd73046151fa21f476203ddf7327d826d4b6f14348f8b44126c5a65510f36cd3"

    url "https://github.com/yuemiyuki/risuko/releases/download/v#{version}/Risuko_#{version}_darwin_x64.dmg"
  end

  name "Risuko"
  desc "Full-featured download manager"
  homepage "https://risuko.vercel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Risuko.app"

  zap trash: [
    "~/Library/Application Support/app.risuko.native",
    "~/Library/Caches/app.risuko.native",
    "~/Library/Logs/Risuko",
    "~/Library/Preferences/app.risuko.native.plist",
    "~/Library/Saved Application State/app.risuko.native.savedState",
  ]
end
