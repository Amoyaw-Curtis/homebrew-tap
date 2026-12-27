cask "wanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "688137e875b8aa8ca69aa4b70d7296879a4a78135e33d638a250fffa2d920c7f",
         intel: :no_check

  url "https://github.com/Amoyaw-Curtis/homebrew-tap/releases/download/v#{version}/WANote_#{version}_#{arch}.dmg"
  name "WANote"
  desc "Local-first markdown notes app with AI-assisted capture"
  homepage "https://github.com/Amoyaw-Curtis/homebrew-tap"

  depends_on :macos

  app "WANote.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-cr", "{{appdir}}/WANote.app"],
        writable_paths: ["WANote.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  zap trash: [
    "~/Library/Application Support/org.amonote.desktop",
    "~/Library/Caches/org.amonote.desktop",
    "~/Library/Preferences/org.amonote.desktop.plist",
    "~/Library/WebKit/org.amonote.desktop",
  ]

  caveats <<~EOS
    Gatekeeper quarantine attributes are cleared automatically on install/upgrade.
    If macOS still prompts on first launch, run:
      xattr -cr /Applications/WANote.app
  EOS
end
