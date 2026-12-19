cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.39"
  sha256 arm:   "a4e86aa385fdfdb628fa94b2d05f4d86894a763cc39ea53faabb2b478c653aa9",
         intel: "d1447240330b92aa5d8099e8ada54087126d8a69bab835f045f6c11fcc7a3dfc"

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
