# Written by scripts/brew-cask.py of Crux's repository for each release; an edit here is overwritten.
cask "crux" do
  version "0.9.11"
  sha256 "7fa476cb62f1457b7b0e7d33e919b77d6346fc6f1a0ea6fc73c007218fe12442"

  url "https://crux.lixsl.net/releases/#{version}/crux-#{version}-macos-arm64.zip"
  name "Crux"
  desc "Fast, light IDE with your agents inside"
  homepage "https://crux.lixsl.net/"

  livecheck do
    url "https://crux.lixsl.net/releases/stable.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Crux.app"
  binary "#{appdir}/Crux.app/Contents/Resources/app/crux-command", target: "crux"

  # not notarized yet: with the quarantine mark macOS would refuse to open it
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Crux.app"]
  end

  uninstall quit: "net.lixsl.crux"

  zap trash: [
    "~/.crux",
    "~/Library/Caches/net.lixsl.crux",
    "~/Library/Preferences/net.lixsl.crux.plist",
    "~/Library/WebKit/net.lixsl.crux",
  ]
end
