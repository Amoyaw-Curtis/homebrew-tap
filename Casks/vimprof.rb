cask "vimprof" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "3c747406c32ff88112d5c1440335ded6dee34ce9f7548770830397e60d67e507",
         intel: :no_check

  url "https://github.com/Amoyaw-Curtis/homebrew-tap/releases/download/vimprof-v#{version}/VimProf_#{version}_#{arch}.dmg"
  name "VimProf"
  desc "Interactive Vim mastery trainer for React, Vue, and Go"
  homepage "https://github.com/Amoyaw-Curtis/vimprof"

  depends_on :macos

  app "VimProf.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-cr", "{{appdir}}/VimProf.app"],
        writable_paths: ["VimProf.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  zap trash: [
    "~/Library/Application Support/com.amo.vimprof",
    "~/Library/Caches/com.amo.vimprof",
    "~/Library/Preferences/com.amo.vimprof.plist",
    "~/Library/WebKit/com.amo.vimprof",
  ]

  caveats <<~EOS
    Gatekeeper quarantine attributes are cleared automatically on install/upgrade.
    If macOS still prompts on first launch, run:
      xattr -cr /Applications/VimProf.app
  EOS
end
