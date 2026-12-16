cask "risuko-app" do
  version "2.1.0"

  on_arm do
    sha256 "a7b063d74843d7c9c547356af8cd22ecca306de8d6c9317ebb9cdaa1a14fd30d"

    url "https://github.com/yuemiyuki/risuko/releases/download/v#{version}/Risuko_#{version}_darwin_arm64.dmg"
  end
  on_intel do
    sha256 "4f21e7c2ff078a09359cbfd43fd45d43074b3cf6edf03019bd30a556bbcbd494"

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
