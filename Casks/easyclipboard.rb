cask "easyclipboard" do
  version "2.0.6"
  sha256 "e30e7101ff90f013da1b875157a5e273463301ae785762dada88260c8d69ecad"

  url "https://easyclipboard.app/download/EasyClipboard.dmg"
  name "EasyClipboard"
  desc "Visual clipboard manager for macOS"
  homepage "https://easyclipboard.app"

  depends_on macos: ">= :ventura"

  app "EasyClipboard.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/EasyClipboard.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/EasyClipboard",
    "~/Library/Preferences/com.easyclipboard.app.plist",
  ]
end
