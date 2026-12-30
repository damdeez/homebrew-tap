cask "wattabyte" do
  version "1.0"
  sha256 "a3d47e40b6f2d38898cd418986195e4a2e65eacf2f701c4461335a2a1d8f44b3"

  url "https://github.com/damdeez/wattabyte/releases/download/v#{version}/Wattabyte.zip"
  name "Wattabyte"
  desc "Menu bar app that shows power, CPU, GPU and memory use"
  homepage "https://github.com/damdeez/wattabyte"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Wattabyte.app"
  binary "#{appdir}/Wattabyte.app/Contents/MacOS/Wattabyte", target: "wattabyte"

  uninstall quit: "fun.damir.Wattabyte"

  zap trash: "~/Library/Preferences/fun.damir.Wattabyte.plist"

  caveats <<~EOS
    To see whether now is a good time for heavy work on this Mac, run:
      wattabyte check

    Coding agents can use it too:
      https://github.com/damdeez/wattabyte#for-ai-agents
  EOS
end
