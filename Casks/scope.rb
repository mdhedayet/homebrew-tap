cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.38"
  sha256 arm:   "2df8ac5ea8a4ce048c70d104e1b8e60b9df08a615d5490d083d9957dc52c623f",
         intel: "87b4645ad1daf2fb819051cb07d2fafb1266ee518ab92207a04092c12a970cb9"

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
