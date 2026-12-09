cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.36"
  sha256 arm:   "647b72c0b361b7f4bf1979d23949a71aea91086d31094945258da2482a174dfb",
         intel: "0ecff63caa2299caa708e85fee6b1cd2e69aaeb6aea7c93d1b742e5355d102e0"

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
