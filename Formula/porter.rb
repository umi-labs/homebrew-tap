class Porter < Formula
  desc "Porter is a CLI for migrating content between CMS platforms."
  homepage "https://github.com/umi-labs/porter"
  version "2.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/umi-labs/porter/releases/download/v2.2.1/porter-cli-aarch64-apple-darwin.tar.xz"
      sha256 "9c90d9b352bce2645542411a89f09a82f190fcf98f7b48926f363db54e5b433d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/umi-labs/porter/releases/download/v2.2.1/porter-cli-x86_64-apple-darwin.tar.xz"
      sha256 "cb9c2d30d82e0da70ca03a9b3e26d5892a237cdc98dcc3a81a3e599c40e34e8f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/umi-labs/porter/releases/download/v2.2.1/porter-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "932195747960f51fff95ab27a8dd66e9c6aa1c482f6702e6c6a1109b4385778a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/umi-labs/porter/releases/download/v2.2.1/porter-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cf04719ab6aefac1e4cdf9845c245131a3023ad9be6c196ce604b382d754d484"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "porter"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "porter"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "porter"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "porter"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
