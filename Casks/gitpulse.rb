# Reference copy of Casks/gitpulse.rb in drosam/homebrew-tap.
# The release workflow rewrites `version` and `sha256` in the tap on each stable tag
# (tap GitHub App token, see CONTRIBUTING.md).
cask "gitpulse" do
  version "0.2.0"
  sha256 "dd448757dd93329d3f1b3b863a78b12dc8f6f3f832b40d9824d69bb07c4c47ef"

  url "https://github.com/drosam/gitpulse/releases/download/v#{version}/GitPulse-#{version}.zip"
  name "GitPulse"
  desc "Menu bar app that tracks your GitHub pull requests and review requests"
  homepage "https://github.com/drosam/gitpulse"

  depends_on macos: :sequoia

  app "GitPulse.app"

  # Unsigned build: drop the quarantine flag so Gatekeeper doesn't block launch.
  # Default appdir only; a custom --appdir keeps quarantine instead of failing the install.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "/Applications/GitPulse.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Caches/dev.davidrosa.gitpulse",
    "~/Library/HTTPStorages/dev.davidrosa.gitpulse",
    "~/Library/HTTPStorages/dev.davidrosa.gitpulse.binarycookies",
    "~/Library/Preferences/dev.davidrosa.gitpulse.plist",
    "~/Library/Saved Application State/dev.davidrosa.gitpulse.savedState",
  ]
end
