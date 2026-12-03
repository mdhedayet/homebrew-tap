cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.29"
  sha256 arm:   "2bb77f54c049acdc6ca7c9c06dff6ec2cebf5aeca605a41a8999fa535687feb1",
         intel: "a1b82dcb35bac8935ab4f3ac699aef5699b74dbd1c14f8ea7981e61a7af0e216"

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
