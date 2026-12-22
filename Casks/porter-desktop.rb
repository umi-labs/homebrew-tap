cask "porter-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.3.0"
  sha256 arm:   "9392ed9c4ef953a0f74d17af0126e7f3484cf9d0c979fba96e325040135f0adf",
         intel: "785b7bd564c74893c7dd02d93a0508677198e8f815e25e237daa1810817551cd"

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
