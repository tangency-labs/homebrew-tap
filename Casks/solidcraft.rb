cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.71.0"
  sha256 arm:   "88e6201752175b37353f5eb974753da7a7af2b02962908dee90515b5f4201711",
         intel: "8fb5c105930b3fc83ed9e24545982b3190932be2a29895b8cc5963f4e68c393a"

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
