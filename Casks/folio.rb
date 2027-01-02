cask "folio" do
  version "0.2.0"
  sha256 "1518ed619ed420da14ae560474e3bcd71c57460b4773a3ecf32f68ffd754d82d"

  url "https://github.com/AdarshaGS/folio/releases/download/v#{version}/Folio-#{version}.dmg"
  name "Folio"
  desc "Notes app with pages, folders, databases and Claude"
  homepage "https://github.com/AdarshaGS/folio"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Folio.app"

  # There is no zap section on purpose: it would delete the user's notes.
  caveats <<~TEXT
    Folio is not signed with an Apple Developer ID, so macOS blocks the first open.
    Go to System Settings > Privacy & Security and choose Open Anyway.
    Uninstalling Folio keeps your notes in ~/Library/Application Support/Folio.
  TEXT
end
