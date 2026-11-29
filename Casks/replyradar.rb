cask "replyradar" do
  version "6.0.0"
  sha256 "ddce0b166fe0477efc5bd393c38aaba4ae348b01cb4d5cd2bfcf3c3c3835541a"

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
