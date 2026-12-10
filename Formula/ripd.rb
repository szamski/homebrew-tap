class Ripd < Formula
  desc "Daemon of ripperdoc: owns the agent processes and keeps every thread in SQLite"
  homepage "https://www.ripperdoc.dev"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.1/ripd-aarch64-apple-darwin.tar.xz"
      sha256 "97a029f00d6e9d88a4f99af22951551200cb0bf2fe38e47f9e9f8ae55cf325cc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.1/ripd-x86_64-apple-darwin.tar.xz"
      sha256 "e1118f6e17d6ab8a5d91f51503f79ac5aed5f5a2137256df1790c60148d21cc0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.1/ripd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7af0b096752464a1993860b65ab89abdc1e704dc822cc3dc7e3c33cd56af027f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.1/ripd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2abd94f31856a55910180449cf73e12f1d19749f739fb070a88577ad9f420900"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
      bin.install "ripd"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ripd"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ripd"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ripd"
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
