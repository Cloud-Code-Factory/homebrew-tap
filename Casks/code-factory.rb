cask "code-factory" do
  version "0.2.1"
  sha256 "ef738f943d6d0591d10a2886a6cbf260ce4cdf5fa798d723451f7409e7f8a2b5"

  url "https://github.com/Cloud-Code-Factory/homebrew-tap/releases/download/v#{version}/code-factory-#{version}.zip"
  name "Code Factory"
  desc "Runs ready GitHub issues in Claude Code sessions, from the menu bar"
  homepage "https://github.com/Cloud-Code-Factory/homebrew-tap"

  depends_on formula: "gh"
  depends_on formula: "node"
  depends_on formula: "tmux"
  depends_on macos: :ventura

  app "Code Factory.app"
  binary "#{appdir}/Code Factory.app/Contents/MacOS/code-factory", target: "code-factory"

  zap trash: "~/.config/code-factory"

  caveats <<~EOS
    Code Factory runs Claude Code, which brew doesn't install. Install it:
      curl -fsSL https://claude.ai/install.sh | bash
    and sign in with your claude.ai account:
      claude
    Then sign in to GitHub:
      gh auth login

    Open Code Factory from /Applications, or run code-factory in a terminal.
  EOS
end
