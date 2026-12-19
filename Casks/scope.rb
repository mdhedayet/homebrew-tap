cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.40"
  sha256 arm:   "104ea21ede467a1c4f0a76343df59026f35a8e7f9001935a0b7b3866e9742dc9",
         intel: "043006e91b3377582077e07bedd5628419fcace62e0140b810a4f87c035bbb3a"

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
