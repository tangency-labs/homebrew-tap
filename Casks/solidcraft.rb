cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.78.0"
  sha256 arm:   "f3bb3e23e81a201698885666ed7642c5d82e70ec4eece6ffad0d6a26a2226850",
         intel: "f8846dc0aa8c42b6d93c69f7c318c07305dd14c8cb56a9df45bb10258b2b0881"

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
