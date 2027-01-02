cask "amopix" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.4"
  sha256 arm:   "56012a321316922e86759cafd8c31a264777c8e6e42048d850b9362c0ec78c62",
         intel: :no_check

  url "https://github.com/Amoyaw-Curtis/homebrew-tap/releases/download/amopix-v#{version}/AmoPix_#{version}_#{arch}.dmg"
  name "AmoPix"
  desc "Fast local photo organizer, deduplicator, and quality analyzer"
  homepage "https://github.com/Amoyaw-Curtis/amopix"

  depends_on :macos

  app "AmoPix.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-cr", "{{appdir}}/AmoPix.app"],
        writable_paths: ["AmoPix.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  zap trash: [
    "~/Library/Application Support/com.amopix.desktop",
    "~/Library/Caches/com.amopix.desktop",
    "~/Library/Preferences/com.amopix.desktop.plist",
    "~/Library/WebKit/com.amopix.desktop",
  ]

  caveats <<~EOS
    Gatekeeper quarantine attributes are cleared automatically on install/upgrade.
    If macOS still prompts on first launch, run:
      xattr -cr /Applications/AmoPix.app
  EOS
end
