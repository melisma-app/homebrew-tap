cask "melisma" do
  version "1.2.1"
  sha256 "d3f0d5dfc3b20245ef3e70675458038772955688d826747253b210e6d4c3bd27"

  url "https://github.com/melisma-app/Melisma/releases/download/v#{version}/Melisma-#{version}-arm64.dmg"
  name "Melisma"
  desc "Seamless ambient menu-bar fusion and rounded-corner seam elimination for macOS"
  homepage "https://melisma-app.github.io/Melisma/"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Melisma.app"

  caveats <<~EOS
    Melisma is free, open-source GPL-3.0 software distributed with an ad-hoc signature.
    Install with `--no-quarantine` to avoid Gatekeeper prompts:
      brew install --cask --no-quarantine melisma-app/tap/melisma

    If you already installed without `--no-quarantine`, run once:
      xattr -cr /Applications/Melisma.app
  EOS

  zap trash: [
    "~/Library/Preferences/app.melisma.Melisma.plist",
    "~/Library/Caches/app.melisma.Melisma",
  ]
end
