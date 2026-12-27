cask "vimprof" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "04831af9967a347eff6bb44942b7dc515d93ad45220ce8aa10d69fbdc9954d7e",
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
