# Homebrew cask for Arbor (synced automatically to iebb/homebrew-tap on each release).
#   brew install --cask iebb/tap/arbor
cask "arbor" do
  version "1.0.2"
  sha256 "37fe6ea7ea72aaa75db09f5725e80d240b328e0f4fd5f4ee07b39faf8290700d"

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
