cask "wanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "d9d0ca245c4ba1809ab825544e44f6aad67eb2bba3cd61c2b5cc95a2bb32911a",
         intel: :no_check

  url "https://github.com/Amoyaw-Curtis/homebrew-tap/releases/download/v#{version}/WANote_#{version}_#{arch}.dmg"
  name "WANote"
  desc "Local-first markdown notes app with AI-assisted capture"
  homepage "https://github.com/Amoyaw-Curtis/homebrew-tap"

  app "WANote.app"

  caveats <<~EOS
    If macOS Gatekeeper warns on first launch, run:
      xattr -cr /Applications/WANote.app
  EOS

  zap trash: [
    "~/Library/Application Support/org.amonote.desktop",
    "~/Library/Caches/org.amonote.desktop",
    "~/Library/Preferences/org.amonote.desktop.plist",
    "~/Library/WebKit/org.amonote.desktop",
  ]
end
