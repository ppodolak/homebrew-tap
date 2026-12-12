class Outpost < Formula
  desc "Terminal client for Inbox: team chat and the shared help desk"
  homepage "https://github.com/ppodolak/outpost"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.1/outpost-aarch64-apple-darwin.tar.xz"
      sha256 "cb3bdfd327e4a3e8ea0d13b8885a0a9ee6607c53eb4307f0e563e19ae261db98"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.1/outpost-x86_64-apple-darwin.tar.xz"
      sha256 "698652c76860e475cf9548ab1c36857c341eca72f79291a15b2fe209bb103b2c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.1/outpost-aarch64-unknown-linux-musl.tar.xz"
      sha256 "8934d335b4dc782c95eeb2ab220085a52612288229d950386e59b22b85130476"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.1/outpost-x86_64-unknown-linux-musl.tar.xz"
      sha256 "5bdccd44e56c04de745a9eebd0f20e97983ff9386ee1e7ee4e2e5a1d70fe8da1"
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
