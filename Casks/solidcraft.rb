cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.72.0"
  sha256 arm:   "32612c2a09b3ef6817bad41ad562cdad082716df46afdc12d395d60771f283f5",
         intel: "e90b4c1cba8228cb61fb0f1e59521d680dd52a1d9c6a46ddcfa382a3f3b6115a"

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
