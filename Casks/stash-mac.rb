cask "stash-mac" do
  version "1.12.0"
  sha256 "247de83e58290fe980a6129325442968553e3fb4e5c19126049cb55445be2004"

  url "https://github.com/msjurset/stash-mac/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Mac app for storing, organizing, and retrieving content"
  homepage "https://github.com/msjurset/stash-mac"

  depends_on formula: "msjurset/tap/gostash"

  app "Stash.app"
end
