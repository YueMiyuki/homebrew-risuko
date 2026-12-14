cask "risuko-app" do
  version "2.0.4"

  on_arm do
    sha256 "02e62d88f23bad508d7662f8fe9172d2160395bc33bf9ce3e2fab918090e4d39"

    url "https://github.com/yuemiyuki/risuko/releases/download/v#{version}/Risuko_#{version}_darwin_arm64.dmg"
  end
  on_intel do
    sha256 "bdc41f4ecdd1802ad1c77518a5cfa4d9200b874cefcdbd99def537e0777e74f7"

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
