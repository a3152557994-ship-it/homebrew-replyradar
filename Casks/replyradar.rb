cask "replyradar" do
  version "6.0.0"
  sha256 "0e64ce3a8629749908ae05d3202def935700c66b43514b10d34e1a31fb07f591"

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
