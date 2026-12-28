cask "plop" do
  version "0.4.0"
  sha256 "d2f69d13fe70008d80e1e7c5c3fe5f2811c5598ede35b0e4f62a6bd9e410cf32"

  url "https://github.com/damdeez/plop/releases/download/v#{version}/Plop.zip"
  name "Plop"
  desc "Scratchpad that looks like a code editor and keeps what you type"
  homepage "https://github.com/damdeez/plop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Plop.app"

  # Leaves the notes alone. They're in ~/Library/Application Support/Plop.
  zap trash: [
    "~/Library/Preferences/me.damdeez.Plop.plist",
    "~/Library/Saved Application State/me.damdeez.Plop.savedState",
  ]
end
