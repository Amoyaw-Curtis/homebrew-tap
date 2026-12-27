cask "vimprof" do
  version "0.1.0"
  sha256 "04831af9967a347eff6bb44942b7dc515d93ad45220ce8aa10d69fbdc9954d7e"

  url "https://github.com/Amoyaw-Curtis/vimprof/releases/download/v#{version}/VimProf_#{version}_aarch64.dmg"
  name "VimProf"
  desc "Interactive Vim mastery trainer for React, Vue, and Go"
  homepage "https://github.com/Amoyaw-Curtis/vimprof"

  app "VimProf.app"
end
