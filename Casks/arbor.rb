# Homebrew cask for Arbor (synced automatically to iebb/homebrew-tap on each release).
#   brew install --cask iebb/tap/arbor
cask "arbor" do
  version "1.0.1"
  sha256 "6678e22b6366597ee260f551bcce79db12ab0f9298777d0b7275da8291158eda"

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
