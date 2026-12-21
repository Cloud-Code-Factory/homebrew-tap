# License: FSL-1.1-ALv2 (https://github.com/Cloud-Code-Factory/code-factory/blob/main/LICENSE)
cask "code-factory" do
  version "0.2.4"
  sha256 "13f86265c55eb721d16f1d4bab31252ab2f3e3f805f7250a02ec8540eec4fb6d"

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
