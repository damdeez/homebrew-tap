cask "plop" do
  version "0.6.0"
  sha256 "9eba80a07e0e8d6c38604ca1283773abd9ba04ca2088af482c0f48c0204c833d"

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
