cask "porter-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.2.2"
  sha256 arm:   "69cf027b234be430f0b66d31bc95ec5f168285e44d395a67f804af57c3848047",
         intel: "02920e6a65c6f77b5d02d591cc97b990dc01b7f9d084ab2fcbf1e32275fe1284"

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
