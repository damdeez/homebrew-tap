cask "plop" do
  version "0.7.1"
  sha256 "9b4105f04ba987cb6fbe3fd7efe3a65e362a937e6f45983092611d915011b2bb"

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
