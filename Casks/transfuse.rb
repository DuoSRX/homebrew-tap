cask "transfuse" do
  version "0.4.0"
  sha256 "f66e3c9c7c333217ce1450178069c3bc9bd0ec584e702db334fc68e8fb24c235"

  url "https://github.com/DuoSRX/transfuse/releases/download/v#{version}/Transfuse-macOS-arm64.dmg"
  name "Transfuse"
  desc "Fast, memory-safe BitTorrent desktop client and WebAssembly seedbox deck written in Blood"
  homepage "https://github.com/DuoSRX/transfuse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Transfuse.app"

  zap trash: [
    "~/Library/Application Support/Transfuse",
    "~/Downloads/.transfuse-session.json",
  ]
end
