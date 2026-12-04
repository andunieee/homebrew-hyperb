cask "hyperb" do
  version "1.8"
  sha256 "62e6bfc3509cd40f23540030fda764247ef3441a2b946587c82f7228b52f4605"

  url "https://github.com/hypereffect/hyperb/releases/download/desktop-1-8/hyperb-desktop-macos-arm64-v#{version}.zip"
  name "hyperb"
  desc "A browser for hypereffect apps"
  homepage "https://github.com/hypereffect/hyperb"

  depends_on arch: :arm64

  app "hyperb.app"

  # the app is unsigned, so clear the quarantine flag instead of making users do it
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/hyperb.app"]
  end

  zap trash: [
    "~/.config/hyperb",
    "~/.local/share/hyperb",
    "~/Library/Caches/hyperb",
  ]
end
