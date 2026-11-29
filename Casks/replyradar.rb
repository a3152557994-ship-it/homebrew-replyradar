cask "replyradar" do
  version "6.0.0"
  sha256 "2bc6076370df159188a30f7b70122b045faf71d27366b02da81bfa782de17ac4"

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
