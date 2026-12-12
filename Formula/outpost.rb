class Outpost < Formula
  desc "Terminal client for Inbox: team chat and the shared help desk"
  homepage "https://github.com/ppodolak/outpost"
  version "0.6.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.4/outpost-aarch64-apple-darwin.tar.xz"
      sha256 "3740f04c468604894bc8b64513b99d59307b464cbc9adc0804646bff24751159"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.4/outpost-x86_64-apple-darwin.tar.xz"
      sha256 "4169620e551dc1b839f53283e2d8916954926034901e732f3ebaa190086dc0da"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.4/outpost-aarch64-unknown-linux-musl.tar.xz"
      sha256 "941ced7581f5451e9ab3a5c169174fac7c977d42e3a88f4c0ee9490a417d29a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ppodolak/outpost/releases/download/v0.6.4/outpost-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b13f9adc767196e3a7c3f73348beaa747393f376ebba58599e31d11713b59439"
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
