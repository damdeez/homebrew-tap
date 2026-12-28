cask "plop" do
  version "0.5.1"
  sha256 "f1dabf1958f69e6351458f5e6c0d11ebf26f96178e5996a59aa54459c97c128e"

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
