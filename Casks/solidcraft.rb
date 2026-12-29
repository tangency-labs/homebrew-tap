cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.77.0"
  sha256 arm:   "bfb1d0ab0eb0ddb6dbeee973468831397ac67cb3cc8ed788aa06e043ca66d905",
         intel: "149442bb4b33f019e8b5ea97d5db8eb06aad112d75a8498ca51f28ef28388e1c"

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
