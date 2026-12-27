cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.75.0"
  sha256 arm:   "1f3bfb27f358922c6db66d2feedb8f5858fcc3fb7e3ca4afd1a2252bed20edb7",
         intel: "12ae13d48ff9b4fa37f6ff89a7e7c14be0947c189f573e56fb9dad986235604f"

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
