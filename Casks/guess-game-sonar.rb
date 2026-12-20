cask "guess-game-sonar" do
  version "0.2.22"
  sha256 "e763ece7eb78cf6f7d846c7551fba3bb9113ae51902eb77b42cb9586b9624a24"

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
