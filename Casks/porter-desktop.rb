cask "porter-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.2.1"
  sha256 arm:   "659f124fecd3fbd91e5bd488d8191d0b7a5c9a1331df202a35b961078fc8b9d4",
         intel: "e151b8bdcfc0455430f790ee2495d5a229040f14d1716a63f10a37d06c261351"

  url "https://github.com/umi-labs/porter/releases/download/v#{version}/Porter_#{version}_#{arch}.dmg"
  name "Porter"
  desc "Desktop app for Porter, Umi's site migration tool"
  homepage "https://github.com/umi-labs/porter"

  depends_on :macos

  app "Porter.app"

  # Not notarised yet (no Apple Developer ID): clear quarantine so Gatekeeper allows it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Porter.app"]
  end
end
