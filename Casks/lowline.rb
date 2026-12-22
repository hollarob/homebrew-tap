cask "lowline" do
  version "0.1.0"
  sha256 "7aec955f53e6a6df8096ae23eed96060ad7a13abc3dba8088979e8a10f8f21dd"

  url "https://github.com/hollarob/lowline/releases/download/v#{version}/Lowline-#{version}.zip"
  name "Lowline"
  desc "Menu bar host that runs Audio Unit effects between audio devices"
  homepage "https://github.com/hollarob/lowline"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Lowline.app"
  binary "#{appdir}/Lowline.app/Contents/MacOS/lowline"

  uninstall quit: "io.github.hollarob.lowline"

  zap trash: [
    "~/Library/Application Support/Lowline",
    "~/Library/LaunchAgents/io.github.hollarob.lowline.plist",
    "~/Library/Preferences/io.github.hollarob.lowline.plist",
  ]

  caveats <<~EOS
    Lowline is not notarised by Apple. macOS blocks the first start: choose
    "Open Anyway" in System Settings, Privacy & Security.
    It needs macOS 14.2 or later.
  EOS
end
