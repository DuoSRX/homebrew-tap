cask "artery" do
  version "0.3.0"
  sha256 "5f36757cb16d7d15f99d7165c250a62bdcce681dac8bc5236b5733e9c0c9b3a6"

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
