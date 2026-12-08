cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.34"
  sha256 arm:   "bd1bbc79ab1184e6889bae5d6d01464fc06d9e2d629a975ccf934a8d92b08c46",
         intel: "f1209ba22011644bb835e4fb8090ab5235ec848437083055cf2bf1f67f1e6a73"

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
