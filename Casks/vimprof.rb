cask "vimprof" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "04831af9967a347eff6bb44942b7dc515d93ad45220ce8aa10d69fbdc9954d7e",
         intel: :no_check

  url "https://github.com/Amoyaw-Curtis/homebrew-tap/releases/download/vimprof-v#{version}/VimProf_#{version}_#{arch}.dmg"
  name "VimProf"
  desc "Interactive Vim mastery trainer for React, Vue, and Go"
  homepage "https://github.com/Amoyaw-Curtis/vimprof"

  depends_on macos: ">= :catalina"

  app "VimProf.app"

  caveats <<~EOS
    If macOS prompts on first launch, run:
      xattr -cr /Applications/VimProf.app
  EOS

  zap trash: [
    "~/Library/Application Support/com.amo.vimprof",
    "~/Library/Caches/com.amo.vimprof",
    "~/Library/Preferences/com.amo.vimprof.plist",
    "~/Library/WebKit/com.amo.vimprof",
  ]
end
