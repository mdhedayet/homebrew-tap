cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.28"
  sha256 arm:   "e7ed1f92df2609fbfed6bc89b2ef3fe43b539ad8e471333efd699d2054524ede",
         intel: "65527166a43de39c6bf5f5e1570b927a0c073dd4d0a3d37b6bd254d2eb6ddb32"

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
