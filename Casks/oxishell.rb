# Homebrew cask template: installs the released Oxishell.app into /Applications
# (the formula only builds the command-line binaries, which macOS does not list
# as an app). The release workflow fills in 1.0.1, a61829258b8e99744bb87149833a7b27c82bc381b9344bd7b189445a7034d205 and
# 7918762dfccb8a024d87b4d86f175a71fc1a89eca192cc17da9baecfb7cd4958 and pushes the result to the tap repository
# (Ajinkyasp99/homebrew-oxishell, as Casks/oxishell.rb).
# Install: brew install Ajinkyasp99/oxishell/oxishell   (or with --cask)
# There is deliberately no formula named oxishell in the tap (the CLI-only one
# is oxishell-cli), so the plain command installs this cask and the app.
cask "oxishell" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1"
  sha256 arm:   "a61829258b8e99744bb87149833a7b27c82bc381b9344bd7b189445a7034d205",
         intel: "7918762dfccb8a024d87b4d86f175a71fc1a89eca192cc17da9baecfb7cd4958"

  url "https://github.com/Ajinkyasp99/oxishell/releases/download/v#{version}/oxishell_#{version}_macos_#{arch}.dmg"
  name "Oxishell"
  desc "Terminal workspace manager for AI coding agents"
  homepage "https://github.com/Ajinkyasp99/oxishell"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Built on macOS 15 against Homebrew libraries that target it (LSMinimumSystemVersion).
  depends_on macos: ">= :sequoia"

  app "Oxishell.app"
  binary "#{appdir}/Oxishell.app/Contents/MacOS/oxi"

  zap trash: [
    "~/.config/oxishell",
    "~/.local/state/oxishell",
    "~/Library/Saved Application State/dev.oxishell.Oxishell.savedState",
  ]

  caveats <<~EOS
    Oxishell is signed ad hoc, not notarized by Apple. If macOS refuses to open it
    the first time, allow it in System Settings > Privacy & Security ("Open Anyway"),
    or run:
      xattr -dr com.apple.quarantine #{appdir}/Oxishell.app

    The `oxi` CLI is linked into Homebrew's bin. If the command-line formula is
    installed, remove it first: brew uninstall --formula oxishell-cli
    (or, from oxishell 0.3.0: brew uninstall --formula oxishell)
  EOS
end
