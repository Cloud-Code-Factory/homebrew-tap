# License: FSL-1.1-ALv2 (https://github.com/Cloud-Code-Factory/code-factory/blob/main/LICENSE)
cask "code-factory" do
  version "0.10.0"
  sha256 "2ac8cb9e675a6135168b0d7020950b07e3a3a51f9ebd6c70b80ac65e5e781ca4"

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
