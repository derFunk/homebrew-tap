class Themd < Formula
  desc "Markdown viewer for the terminal with big BBS-style headings and shareable themes"
  homepage "https://themd.sh"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/derFunk/themd/releases/download/v0.2.0/themd-aarch64-apple-darwin.tar.xz"
      sha256 "0037dbb7e1d83b69fa3f03ae8f8eff5c3f6987aea72a59dd6d580725decaabef"
    end
    if Hardware::CPU.intel?
      url "https://github.com/derFunk/themd/releases/download/v0.2.0/themd-x86_64-apple-darwin.tar.xz"
      sha256 "736c792b5662d12e8552e4bd6a34ceadc07df3934e7d0b6242c04ab3fe07da35"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/derFunk/themd/releases/download/v0.2.0/themd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9d27950634b559f8aa49dc3dd1d7f3b1ee529a047c5890f0a887eed275ff7221"
    end
    if Hardware::CPU.intel?
      url "https://github.com/derFunk/themd/releases/download/v0.2.0/themd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f8412a7fd49a0bbfa3fe97976c68f124eb4fcc8b2aa444004ffca3816a93fc95"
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
      bin.install "themd"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "themd"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "themd"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "themd"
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
