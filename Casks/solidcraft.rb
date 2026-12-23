cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.70.0"
  sha256 arm:   "1f1ecb0e21f36e72789ac3d97ca0e6c41df1dd2eddd13f44847248a71af5c53b",
         intel: "871bf41f3328616d6f6eb77b31668d82a0daf616ceb760707cf3d2a87f981697"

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
