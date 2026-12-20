class Themd < Formula
  desc "Markdown viewer for the terminal with big BBS-style headings and shareable themes"
  homepage "https://themd.sh"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/derFunk/themd/releases/download/v0.1.0/themd-aarch64-apple-darwin.tar.xz"
      sha256 "868b0082d69469b53524e2e63ba985b48c385e6f63ac414d873b0a79ed8fdc7e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/derFunk/themd/releases/download/v0.1.0/themd-x86_64-apple-darwin.tar.xz"
      sha256 "b994ff4ea015045056f7a57ed0ca77068690ed8d1e8e5544b8d3ba7f68ebaf07"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/derFunk/themd/releases/download/v0.1.0/themd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d9baa9af9e10c8641ee4cb162b85f90a342fd4f35148a45540f627f56a500213"
    end
    if Hardware::CPU.intel?
      url "https://github.com/derFunk/themd/releases/download/v0.1.0/themd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9ffa6a2269fac588579d8d6aa176175c29d946c0dcd0e86b8d6c81a03f10c479"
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
