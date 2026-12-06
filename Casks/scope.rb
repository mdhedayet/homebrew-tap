cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.31"
  sha256 arm:   "018bbd43e8dcee273cffe6f8d02897fbe72d648df3876c2dbaf42a529829d799",
         intel: "69346abef4725cd70396fc66b4ad6ddff6e6b2ff4779e870239cb0527892d2b3"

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
