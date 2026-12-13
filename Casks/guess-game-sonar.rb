cask "guess-game-sonar" do
  version "0.2.17"
  sha256 "ed9fd433f383f7dabe5a2fe4c55181678ea1b4fea6372a1afde07d61c572e68e"

  # The release ships an Apple Silicon binary only.
  depends_on arch: :arm64

  url "https://github.com/NicomDecision/guess-game-sonar/releases/download/v#{version}/guess-game-sonar-macos.zip"
  name "Sonar: Guess the Number"
  desc "Number-guessing game with GPUI desktop and Ratatui terminal interfaces"
  homepage "https://github.com/NicomDecision/guess-game-sonar"

  app "Sonar - Guess the Number.app"
  binary "#{appdir}/Sonar - Guess the Number.app/Contents/MacOS/guess-game-sonar", target: "guess-game-sonar"

  caveats <<~EOS
    This build is not signed or notarized, so macOS Gatekeeper may block the
    first launch. If that happens, clear the quarantine flag and retry:
      xattr -dr com.apple.quarantine "/Applications/Sonar - Guess the Number.app"
  EOS
end
