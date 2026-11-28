cask "xiaoxizongguan" do
  version "6.0.0"
  sha256 "372a3a5837c52ad4e1376891e7f63ed5455db25f73a4e82b272d39493a1100aa"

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
