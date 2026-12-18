class Outpost < Formula
  desc "Terminal client for Inbox: team chat and the shared help desk"
  homepage "https://github.com/ppodolak/outpost"
  version "0.6.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.9/outpost-aarch64-apple-darwin.tar.xz"
      sha256 "c82b438d9b2f2cb2d77d3785c7798268f4c39b4571226170d36b000847463b08"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.9/outpost-x86_64-apple-darwin.tar.xz"
      sha256 "9c6b3a139abe86e54e1ac6c43e4c6c52fba1567bc3236e1f973f255d8185b964"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.9/outpost-aarch64-unknown-linux-musl.tar.xz"
      sha256 "ed972e133b2bdf4e9202f8fc460530bd3f9e0e72348bbd269e8b2fb22edb3bd8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.9/outpost-x86_64-unknown-linux-musl.tar.xz"
      sha256 "65e39f3cbe68e0ef1ae0fe1f4f56a5912da0d055beb3bd3f6f5ae7dc77188860"
    end
  end
  license "MIT"
  on_macos do
    depends_on "terminal-notifier"
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "outpost"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "outpost"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "outpost"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "outpost"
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
