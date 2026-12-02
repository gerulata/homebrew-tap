cask "atlas-graph" do
  version "1.4.0"
  sha256 "d151cd00f575afbf2721f1faa8e47990bbca8228284c320427dd0501b4dac03b"

  url "https://gerulata.com/download/atlas/#{version}/Atlas-#{version}-macos-universal.dmg"
  name "Atlas"
  desc "Explore, analyse and lay out very large graphs"
  homepage "https://gerulata.com/atlas"

  livecheck do
    url "https://gerulata.com/download/atlas/appcast/macos-universal.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Atlas.app"
  binary "#{appdir}/Atlas.app/Contents/MacOS/atlas-graph"

  zap trash: [
    "~/Library/Application Support/com.gerulata.atlas",
    "~/Library/Caches/com.gerulata.atlas",
    "~/Library/HTTPStorages/com.gerulata.atlas",
    "~/Library/Logs/com.gerulata.atlas",
    "~/Library/Preferences/com.gerulata.atlas.plist",
    "~/Library/Saved Application State/com.gerulata.atlas.savedState",
  ]
end
