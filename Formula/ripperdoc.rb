class Ripperdoc < Formula
  desc "Terminal client and CLI for ripperdoc: many coding-agent threads, one nervous system"
  homepage "https://www.ripperdoc.dev"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.1/rip-aarch64-apple-darwin.tar.xz"
      sha256 "ae769cc49c3ef9124e848f36a4eeceec52ccc9d5accffde55546ef33fcb88d16"
    end
    if Hardware::CPU.intel?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.1/rip-x86_64-apple-darwin.tar.xz"
      sha256 "844e742d2f45af62313cbba40d51a2d38fb29296ae6989c8a33a8c0910589a2d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.1/rip-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3f8395477c95fadcf3a6501acfbf63ebef1415135b0da64d09ab8d3169789d6f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.1/rip-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9e902515bed18aed3ecd7ccaa5d12b1e2cc4d7819984c42159a51ac6dba8cb12"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]
  depends_on "ripd"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "rip"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rip"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rip"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rip"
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
