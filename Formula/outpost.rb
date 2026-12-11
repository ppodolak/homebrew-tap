class Outpost < Formula
  desc "Terminal client for Inbox: team chat and the shared help desk"
  homepage "https://github.com/ppodolak/outpost"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.2.0/outpost-aarch64-apple-darwin.tar.xz"
      sha256 "4dd0ebe606a6a9b8b6aa5b3b5f78a6ce886f27752ab2fbb0535b52f5a325df90"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.2.0/outpost-x86_64-apple-darwin.tar.xz"
      sha256 "232f80b92b2157e2e00e35297f6b14fe05627a184276df999b8d3137b6c5c17e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.2.0/outpost-aarch64-unknown-linux-musl.tar.xz"
      sha256 "850d5a42efa6cef4640cf5b6463e12e9982af92d14bdc6929c7e2c10f61e09af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.2.0/outpost-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b62ea419d2ee2baeda050ce5c1c74887bcf1cb6e2e9f6fc523fc87db81f58823"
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
