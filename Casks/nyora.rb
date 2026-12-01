cask "nyora" do
  arch arm: "arm64", intel: "x64"

  version "3.1.35"
  sha256 arm:   "9730ddba638e17d1f08eef3e04b8e284591281765c6ac1fc656c7b186cf2bbb5",
         intel: "eebc86af3beabdfd700aad3019d8e841a10daceb81746446541ac529229160bd"

  url "https://github.com/Nyora-Manga/nyora-mac/releases/download/v#{version}/Nyora-#{version}-mac-#{arch}.dmg",
      verified: "github.com/Nyora-Manga/nyora-mac/"
  name "Nyora"
  desc "AI-powered manga reader"
  homepage "https://nyora.xyz/"

  # Always tracks the newest Nyora for macOS GitHub release, so `brew livecheck`
  # (and the auto-bump tooling) flags this cask the moment a newer version ships.
  livecheck do
    url :url
    strategy :github_latest
  end

  # Electron desktop build, published for both Apple Silicon and Intel.
  depends_on macos: :sonoma

  app "Nyora.app"

  zap trash: [
    "~/Library/Application Support/app.nyora.desktop.preview",
    "~/Library/Caches/app.nyora.desktop.preview",
    "~/Library/Preferences/app.nyora.desktop.preview.plist",
    "~/Library/Saved Application State/app.nyora.desktop.preview.savedState",
  ]

  caveats <<~EOS
    Nyora is not notarised, so macOS blocks it on first launch.
    Allow it once via  System Settings → Privacy & Security → "Open Anyway",
    or clear the download quarantine:

      xattr -dr com.apple.quarantine "/Applications/Nyora.app"

    To skip the prompt entirely, install with:

      brew install --cask --no-quarantine nyora
  EOS
end
