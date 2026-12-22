cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.69.2"
  sha256 arm:   "a72bef7d9bbd3d6f231bf4d8dff99f474593d8e18ec69d69e8b7a09841e2618a",
         intel: "4b8d24b92c872bafc96894928b91f4c9e62e2ae95a162b0c587b91743fad4984"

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
