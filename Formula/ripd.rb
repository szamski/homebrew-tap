class Ripd < Formula
  desc "Daemon of ripperdoc: owns the agent processes and keeps every thread in SQLite"
  homepage "https://www.ripperdoc.dev"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.0/ripd-aarch64-apple-darwin.tar.xz"
      sha256 "39340fd671b4b3d7cc2aa3d69ea6f444f97f309a2e17da87270e15a523aa31b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.0/ripd-x86_64-apple-darwin.tar.xz"
      sha256 "80f5a29300a21b543aa2db0fecc14282b66721b016aca0ea07ed5e36641a1221"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.0/ripd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ae7e0fc98c178d872f83c7d8a3a1b3babb3b9742dffa8b735c18de5528719359"
    end
    if Hardware::CPU.intel?
      url "https://github.com/szamski/ripperdoc-tui/releases/download/v0.1.0/ripd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "849322fdcfb5fc3eec3ba49671eb9895c01dc291e08fe430a2807f3ce49be22e"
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
