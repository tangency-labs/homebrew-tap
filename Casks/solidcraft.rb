cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.81.0"
  sha256 arm:   "37b33bf28b3effcd19fb203587f93117064f6331defe95654097688d580c95c6",
         intel: "c12dbc480699d8bd30b5da65e05279e496250fa51371aa9ac62ea4067970001a"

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
