cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.74.0"
  sha256 arm:   "112bb02033798ece3d0adc3de2ef81d3e9b8ac122351be0da09996560144e113",
         intel: "656a8505e36a78340679a0c1f022049eddc51d5556a84e6d9a14ebcaa43bbadb"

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
