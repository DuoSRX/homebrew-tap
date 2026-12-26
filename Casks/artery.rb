cask "artery" do
  version "0.1.1"
  sha256 "5484788d9e3fce7cb78ccf75c71b26b0b13a7aa9e7aac2bb69a0528133927603"

  url "https://github.com/DuoSRX/artery/releases/download/v#{version}/Artery-macOS-arm64.dmg"
  name "Artery"
  desc "Per-app audio mixer and chat-balance dial for macOS using Core Audio process taps"
  homepage "https://github.com/DuoSRX/artery"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Artery.app"

  zap trash: "~/Library/Application Support/Artery"
end
