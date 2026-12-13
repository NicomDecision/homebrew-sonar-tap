cask "guess-game-sonar" do
  version "0.2.15"
  sha256 "8987bae04dfc7d031142e4936b0cad03ce03db4571e5a09ba0ffa4acf3e4612b"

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
