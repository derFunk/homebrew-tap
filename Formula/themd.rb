class Themd < Formula
  desc "Markdown viewer and rendering library for the terminal, with big BBS-style headings, shareable themes and ratatui output"
  homepage "https://themd.sh"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/derFunk/themd/releases/download/v0.3.0/themd-aarch64-apple-darwin.tar.xz"
      sha256 "07a4546f21a708e18987c715387d04a4b716078f19079ef62f6c793df96a4385"
    end
    if Hardware::CPU.intel?
      url "https://github.com/derFunk/themd/releases/download/v0.3.0/themd-x86_64-apple-darwin.tar.xz"
      sha256 "17b9a0230be082c09bb27563ce74f463d99c62c01e369e4785c495a807275194"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/derFunk/themd/releases/download/v0.3.0/themd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "16586316d24a8814948fceb34e9214a501c7d7b12eb776d7b0e35a8e7c159dbf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/derFunk/themd/releases/download/v0.3.0/themd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "608dd6d416d228b3d3a0c9080e4b3507e3567646500c2f3cd837b50a0bf4793a"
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
