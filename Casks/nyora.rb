cask "nyora" do
  arch arm: "arm64", intel: "x64"

  version "3.1.22"
  sha256 arm:   "f86b23b478d6346cc93d351afef8063757c8eac9fef933c15f84685b8ed66202",
         intel: "9693339eab4dd4386569f9648b1e98511d5f087ef47113f29b54d73cce9f1c62"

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
