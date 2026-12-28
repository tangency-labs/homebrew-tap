cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.76.0"
  sha256 arm:   "230c5ff44e69400f9f8e094c8603e41e2a9c1d7554f4ef001a3d2f996af848b7",
         intel: "bddcca59a8b4803406f8191bede57c003f1d68372d97d2d425b4c8d56aaf6a09"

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
