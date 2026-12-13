cask "guess-game-sonar" do
  version "0.2.12"
  sha256 "a8c03c4301f27168ca7d8e419a75401dc93cef99f22173d65eb2a566cfc97026"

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
