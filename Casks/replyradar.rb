cask "replyradar" do
  version "6.0.0"
  sha256 "1c8ae9a6d34f8abef54894f93caa5ad5016305972f212a4e366beed6bd769bdf"

  url "https://github.com/a3152557994-ship-it/tabpulse/releases/download/v#{version}/ReplyRadar-EN-macOS.dmg"
  name "ReplyRadar"
  desc "Native multi-account isolated inbox, 24h buyer-intent lead scanner & 13-tool AI MCP workspace"
  homepage "https://a3152557994-ship-it.github.io/tabpulse/"

  depends_on macos: ">= :monterey"

  app "ReplyRadar.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/ReplyRadar.app"],
                   sudo: false
  end
end
