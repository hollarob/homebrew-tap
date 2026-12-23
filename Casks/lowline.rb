cask "lowline" do
  version "0.1.1"
  sha256 "dd0703c9e170af4b2768faffaaea7943c30b396b4b77e1a37d8cee2eb07615ac"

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

  caveats "Lowline needs macOS 14.2 or later."
end
