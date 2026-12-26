# License: FSL-1.1-ALv2 (https://github.com/Cloud-Code-Factory/code-factory/blob/main/LICENSE)
cask "code-factory" do
  version "0.7.1"
  sha256 "579ae4de9c3b3dbf99a017b1d60e1d223e1248d29b196e50e624bfea3d7e223f"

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
