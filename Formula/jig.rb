class Jig < Formula
  desc "jig: run your dev life from the terminal"
  homepage "https://github.com/sneddonisaac/jig"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.1.0/jig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "8b8ab164414910479fb32128c57052d3f4fbbaf7537603531c22d10f76236b02"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.1.0/jig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "ccc0b2d01a6beb9977a16c1c82db4a382561bdc55a17388108ff7e31b29d184a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.1.0/jig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4307115cec362af17c48a9f9abf238325e2c816dc5376b079edfb806f210e2e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.1.0/jig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "33cedda72207087ae13185a6a048f1283591729fe9c27762385368bb12f2e1e8"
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
