cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.31"
  sha256 arm:   "ce661e2960272555c38106e1f44dcc04f68591a99fb1c5f1f338c4e38b2e448d",
         intel: "b3ea1fada32662143ea830f7236e8a7911d43f5dd07b151a1f1b09d6651516d3"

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
