class Outpost < Formula
  desc "Terminal client for Inbox: team chat and the shared help desk"
  homepage "https://github.com/ppodolak/outpost"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.1.0/outpost-aarch64-apple-darwin.tar.xz"
      sha256 "72745ff0ea97a0577f9d79d6193adf81fe63ccf2e5681ee3ec22060c9ffe9c01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.1.0/outpost-x86_64-apple-darwin.tar.xz"
      sha256 "1b6a952debe1fdbc6293b7f0114352e342eb4f241cd915d628b6779184544de4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.1.0/outpost-aarch64-unknown-linux-musl.tar.xz"
      sha256 "fa0dc02abf251efa8f453eccc44e102a8a4200b13e580947627c95668cb0fc9a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.1.0/outpost-x86_64-unknown-linux-musl.tar.xz"
      sha256 "3639546c886edbaf05a3c3bf08bf5a914bde0423a8e7f0b2bfe91135641a6ffc"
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
