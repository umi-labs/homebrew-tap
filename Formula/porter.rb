class Porter < Formula
  desc "Porter is a CLI for migrating content between CMS platforms."
  homepage "https://github.com/umi-labs/porter"
  version "2.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/umi-labs/porter/releases/download/v2.2.2/porter-cli-aarch64-apple-darwin.tar.xz"
      sha256 "887f858354a5893e32a8a40bc522113a02000a44adc3f03af887b1b53a8879d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/umi-labs/porter/releases/download/v2.2.2/porter-cli-x86_64-apple-darwin.tar.xz"
      sha256 "d25a170ff616f0c469ec2e425647987358b45526ce4328f98d51f358135675ed"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/umi-labs/porter/releases/download/v2.2.2/porter-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d67bb2802e284a918298e32c639539234bb3123301f9f3404846f655938108ec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/umi-labs/porter/releases/download/v2.2.2/porter-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "951ece542bd6d7bf88559a70f11342e6bd3f47cc9c7477728fac36a19c11b0f4"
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
