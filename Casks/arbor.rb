# Homebrew cask for Arbor (synced automatically to iebb/homebrew-tap on each release).
#   brew install --cask iebb/tap/arbor
cask "arbor" do
  version "0.7.0"
  sha256 "9b96009263e79d31ea0162e379e28e1ea5d962a731b1eed5dee1c7eb67d7914e"

  url "https://github.com/iebb/arbor/releases/download/v#{version}/Arbor-#{version}.zip"
  name "Arbor"
  desc "File manager modelled on Windows 11 File Explorer"
  homepage "https://arbor.ieb.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Arbor.app"

  zap trash: [
    "~/Library/Application Support/Arbor",
    "~/Library/Caches/io.github.iebb.arbor",
    "~/Library/Containers/io.github.iebb.arbor",
    "~/Library/Preferences/io.github.iebb.arbor.plist",
  ]
end
