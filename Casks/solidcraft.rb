cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.79.0"
  sha256 arm:   "977d3dcedc8ed79e68b2f48108e3ea50f6afcb5905322bd55a281239fbd39902",
         intel: "8b2d848d383ab56bb478fa4b7a64007e5a023ab73ca8848dbbb7a8ca3d0f74ec"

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
