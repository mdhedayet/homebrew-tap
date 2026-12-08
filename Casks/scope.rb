cask "scope" do
  arch arm: "arm64", intel: "x64"

  version "0.1.32"
  sha256 arm:   "307c8ddd7fe60dec24e66fe61367ced5c5e89a226b79513999966ae48b947b95",
         intel: "12a5c02fa6fddae5ea58c9a0a149cb318263d8a0c04ccaa9bf392e9728fe614d"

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
