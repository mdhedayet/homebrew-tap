cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.26"
  sha256 arm:   "b028422f997c980fec61a2172d198188447dece4f0de5101f51fafe1c132f5ca",
         intel: "ac596ee2555ca524e22cb5111573516ba85e094b27dc58ab0dbef0529d7ba100"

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
