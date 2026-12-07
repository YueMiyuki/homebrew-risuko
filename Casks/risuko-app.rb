cask "risuko-app" do
  version "2.0.2"

  on_arm do
    sha256 "5cf7dae1afede60998989180a2ba50847d0c6a4390c89587100d02efd713d379"

    url "https://github.com/yuemiyuki/risuko/releases/download/v#{version}/Risuko_#{version}_darwin_arm64.dmg"
  end
  on_intel do
    sha256 "7352ccd3dbda8f7782359b5cf44dc6110a72fc0e218fcd662b9f0de9a23fc3b3"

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
