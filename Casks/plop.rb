cask "plop" do
  version "0.3.0"
  sha256 "9d82e18851c71542a6ce4386d409c88582b5d7f34acb52641314b2f11ecc8665"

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
