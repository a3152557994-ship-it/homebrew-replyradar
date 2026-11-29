cask "xiaoxizongguan" do
  version "6.0.0"
  sha256 "2e7e944ff5f3eb069082040a5e64743a9c2eea8f24c73716d021cf12c7b5ccde"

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
