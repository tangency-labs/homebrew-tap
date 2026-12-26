cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.73.0"
  sha256 arm:   "d61e89e2cc387daac904dd357f84ea0b51018d31166edc8e7f814570df4d3d76",
         intel: "6f74ca82fe7f20ff5af63da218afccec85154d92bc9a35cf2e896eaff8b97340"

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
