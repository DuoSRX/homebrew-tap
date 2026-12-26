cask "artery" do
  version "0.2.0"
  sha256 "1fd496bbae3897347bd2adaf161f6c39f87b11e8dce1eab851a01c81b81fe391"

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
