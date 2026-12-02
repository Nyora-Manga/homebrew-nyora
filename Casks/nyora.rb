cask "nyora" do
  arch arm: "arm64", intel: "x64"

  version "3.1.39"
  sha256 arm:   "41c0256f48b8f5a21a1e3f1b2dc2c0a60f66477da11199344b4605d22efa4ca8",
         intel: "477f28e4674909728308f46c5082a670e5590deea4e1f81438c583ea07283453"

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
