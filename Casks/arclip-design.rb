# Written by apps/desktop/scripts/homebrew.ts on every arclip.design release; edits here are overwritten.
cask "arclip-design" do
  version "0.1.2"
  sha256 "a1bc52b0f04e8e867de3502486e091598ec65cf5715cd8351dc2202fadd16296"

  url "https://cdn-aws.arclip.app/libs/desktop/#{version}/arclip-design-#{version}-mac.dmg"
  name "arclip.design"
  desc "AR scene editor"
  homepage "https://arclip.design/desktop"

  auto_updates true
  depends_on macos: ">= :monterey"

  app "arclip.design.app"

  zap trash: [
    "~/Library/Application Support/arclip.design",
    "~/Library/Caches/arclip-design-updater",
    "~/Library/Logs/arclip.design",
    "~/Library/Preferences/design.arclip.desktop.plist",
    "~/Library/Saved Application State/design.arclip.desktop.savedState",
  ]
end
