cask "barcounter" do
  version "1.0.0"
  sha256 "5c63a5b9f8982cc56e93ef446ac19007228e644e4cc16a81050eca40efc0a65e"

  url "https://sonicstudio.jp/apps/barcounter/BarCounter-#{version}.dmg"
  name "BarCounter"
  desc "Menu bar icon manager"
  homepage "https://sonicstudio.jp/apps/barcounter/"

  livecheck do
    url "https://sonicstudio.jp/apps/barcounter/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "BarCounter.app"

  zap trash: [
    "~/Library/Application Support/BarCounter",
    "~/Library/Caches/jp.sonicstudio.BarCounter",
    "~/Library/HTTPStorages/jp.sonicstudio.BarCounter",
    "~/Library/Preferences/jp.sonicstudio.BarCounter.plist",
  ]
end
