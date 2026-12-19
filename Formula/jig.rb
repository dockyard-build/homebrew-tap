class Jig < Formula
  desc "jig: run your dev life from the terminal"
  homepage "https://github.com/sneddonisaac/jig"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.2.0/jig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "86e082a4531705604aa91be94f83d85fa2c3c824d83be15802f5e2cd3b422241"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.2.0/jig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "d128ec6e278497c3629ca921c9b7fa274312920164dcc227fed5b1b6d71d1b3c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.2.0/jig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0d9a836aaa3c2d1a176130281b1cd92452101e491d3f43b14f679bde461b6d67"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.2.0/jig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "72f45004feab63751aadf80604d723a7ffe6d559918b2363112680c97e720cf2"
    end
  end
  license "MIT"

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
      bin.install "jig"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jig"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jig"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jig"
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
