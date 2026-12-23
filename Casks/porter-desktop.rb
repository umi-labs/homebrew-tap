cask "porter-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.4.1"
  sha256 arm:   "eb53e110515e01f27d42e9bbe0c44692346f7fa37670c6b5e821b71613bc33bb",
         intel: "2abe224a8f6083133b189451d6690bc1264405e512639326828ae4174b1b31ef"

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
