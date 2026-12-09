class Ripperdoc < Formula
  desc "Terminal client and CLI for ripperdoc: many coding-agent threads, one nervous system"
  homepage "https://www.ripperdoc.dev"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.0/rip-aarch64-apple-darwin.tar.xz"
      sha256 "c67a6c22dc3fa9555cd9448a2de1aef30f121f9c74ae0306afc3aca95628b305"
    end
    if Hardware::CPU.intel?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.0/rip-x86_64-apple-darwin.tar.xz"
      sha256 "f8dd7c6046bcfc37c92ff298991791ac64082cd2cf5587201b7c1a56c650283a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.0/rip-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "984a2bda5ff346aecb16cc45365b3a73f19325c47639fb520d8cbf223ecf446e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.0/rip-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6dac472188a9b4a35842c23ca83f81f90046c50790376dcf0963721b4f220078"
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
