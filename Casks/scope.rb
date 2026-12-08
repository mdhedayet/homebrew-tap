cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.33"
  sha256 arm:   "a36ebd47444f61d0aa3c458f7a53d57e1befcd6b462514dc2a67f1d36a3bc995",
         intel: "388f15768ba994835891045b5574aeae6237e539584fb0ec9822159f05ce8d40"

  url "https://github.com/mdhedayet/scope-releases/releases/download/v#{version}/Scope-#{version}-#{arch}.dmg"
  name "Scope"
  desc "AI-native code editor with a built-in coding agent"
  homepage "https://scopeide.com"

  app "Scope.app"

  # Not notarized by Apple yet, so clear the download quarantine flag to avoid the Gatekeeper "Not Opened" dialog
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Scope.app"]
  end

  zap trash: [
    "~/Library/Application Support/Scope",
    "~/Library/Preferences/com.scopeide.desktop.plist",
  ]
end
