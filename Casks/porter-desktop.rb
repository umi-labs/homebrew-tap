cask "porter-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.4.0"
  sha256 arm:   "2089c202caf102ff624c54ceaf104b6d22d23715ec31d3ba3ba1dee7b3035fc7",
         intel: "9a883391e29216aa920e198ce73abd87a2edd6c3614afba7d12fb7368de36d3c"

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
