cask "codenotch" do
  version "1.29.1"
  sha256 "6bfbab892c24578b7f3c154a9d7c027c34798fc11ea4256f69adeba520564a3d"

  url "https://github.com/foyoodo/codenotch/releases/download/v#{version}/Codenotch-#{version}-darwin-arm64.zip"
  name "Codenotch"
  desc "Ambient notch bar for AI coding agent usage limits"
  homepage "https://github.com/foyoodo/codenotch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Codenotch.app"

  # Unsigned builds stay quarantined, so Gatekeeper refuses to open them.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Codenotch.app"]
    end
  end

  uninstall quit: "com.vinz.codenotch"

  zap trash: [
    "~/Library/Application Support/Codenotch",
    "~/Library/Caches/com.vinz.codenotch",
    "~/Library/Preferences/com.vinz.codenotch.plist",
    "~/Library/Saved Application State/com.vinz.codenotch.savedState",
  ]

  caveats <<~EOS
    Codenotch is ad-hoc signed and not notarized, and this tap installs the Apple Silicon build.
    This cask removes the quarantine attribute so Gatekeeper does not block
    the app. macOS may still say the developer cannot be verified.
    Homebrew no longer supports --no-quarantine. If the app is installed
    in ~/Applications, run:
      xattr -dr com.apple.quarantine ~/Applications/Codenotch.app
  EOS
end
