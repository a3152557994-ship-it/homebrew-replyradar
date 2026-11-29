cask "xiaoxizongguan" do
  version "6.0.0"
  sha256 "9af61235b9b01689583e04a78c75ac87ac32c0a5434ddb4bbd47c9c97268c0f1"

  url "https://github.com/a3152557994-ship-it/tabpulse/releases/download/v#{version}/XiaoXiZongGuan-CN-macOS.dmg"
  name "消息总管"
  name "ReplyRadar CN"
  desc "多平台多账号物理隔离防串号与 AI 屏幕外隐身并发工作台"
  homepage "https://a3152557994-ship-it.github.io/tabpulse/"

  depends_on macos: ">= :monterey"

  app "消息总管.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/消息总管.app"],
                   sudo: false
  end
end
