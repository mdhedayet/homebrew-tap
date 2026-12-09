cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.37"
  sha256 arm:   "392ad1f051815d211d787e393a457361de62d8484d749549ed7667327e925068",
         intel: "fb58c1a65aa6d12dc2f39427849862fda4cd35f15705990112dcb29a66eddc78"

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
