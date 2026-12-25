cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.72.1"
  sha256 arm:   "455708a1fcd229ec3e62aef18875bb9b800bcf1a2b20292653db339a4adc8469",
         intel: "6ebee93908de1a094a6d57f2b35d45d12943af5f10540591c9949c1f2d5d97ba"

  url "https://github.com/tangency-labs/solidcraft/releases/download/v#{version}/solidcraft-#{version}-macos-#{arch}.dmg"
  name "SolidCraft"
  desc "Open-source parametric 3D CAD"
  homepage "https://solidcraft.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SolidCraft.app"
  binary "#{appdir}/SolidCraft.app/Contents/MacOS/solidcraft-cli"

  zap trash: [
    "~/Library/Application Support/solidcraft",
    "~/Library/Caches/solidcraft",
  ]
end
