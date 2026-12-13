cask "guess-game-sonar" do
  version "0.2.8"
  sha256 "7fc5eeb5ae4660ccfecf3e2157488940129c227049b60fbaf717bbcf0c1d5426"

  url "https://github.com/NicomDecision/guess-game-sonar/releases/download/v#{version}/guess-game-sonar-macos"
  name "GuessGameSonar"
  desc "Number-guessing game with GPUI desktop and Ratatui terminal interfaces"
  homepage "https://github.com/NicomDecision/guess-game-sonar"

  binary "guess-game-sonar-macos", target: "guess-game-sonar"
end
