cask "forgeterm" do
  version "0.29.0"
  sha256 "46becb3c66f6ca117d9a14091fb95e4bd366cc4e0ef0fba976f6625bcb8b9c5e"

  url "https://github.com/ncamaa/forgeterm/releases/download/v#{version}/ForgeTerm-Mac-#{version}.dmg"
  name "ForgeTerm"
  desc "Terminal emulator for multi-project workflows"
  homepage "https://github.com/ncamaa/forgeterm"

  depends_on :macos

  app "ForgeTerm.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/ForgeTerm.app"]
  end

  zap trash: [
    "~/Library/Application Support/ForgeTerm",
    "~/Library/Preferences/com.forgeterm.app.plist",
  ]
end
