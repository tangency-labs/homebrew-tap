cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.80.0"
  sha256 arm:   "b48912bd692ebc8d2de8eeedbf6e2cd32114ac0a822692e6fb33be136d7ca8df",
         intel: "58ece3e0e34d8f0024c86088b135fe8f5599afb65439ea83132071164c346748"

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
