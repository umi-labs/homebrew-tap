class Porter < Formula
  desc "Porter is a CLI for migrating content between CMS platforms."
  homepage "https://github.com/umi-labs/porter"
  version "2.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/umi-labs/porter/releases/download/v2.4.0/porter-cli-aarch64-apple-darwin.tar.xz"
      sha256 "46ed524da61a976812aef33d8ea3e79b241f667cf2e95fb0bd4fd8726f813a2d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/umi-labs/porter/releases/download/v2.4.0/porter-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a28bf692585a00680928501052f0df3dcccbb32300a2fc6a6d7cb7f8855be87c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/umi-labs/porter/releases/download/v2.4.0/porter-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eda90e1161118fe5788d9e6a9b6b309f1c7918f2879da4aacb99317927ff318f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/umi-labs/porter/releases/download/v2.4.0/porter-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ec0dfb13c47c76b9129ec0b02fca27a78e8c35f94a0f24bc10285a123b4d5722"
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
