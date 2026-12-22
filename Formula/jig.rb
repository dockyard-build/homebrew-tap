class Jig < Formula
  desc "jig: run your dev life from the terminal"
  homepage "https://github.com/dockyard-build/jig"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dockyard-build/jig/releases/download/v0.4.0/jig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "832a43517e14bdc2ed34e44831f92cb160aeeb46c2dade23316d2c4ce8534b5b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dockyard-build/jig/releases/download/v0.4.0/jig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "ae201c641e0b6427ee2ceaa622eb0fb5806a7b06187ee5c9b1027dc77d49b6c1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dockyard-build/jig/releases/download/v0.4.0/jig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4e6c6b0b26bc9f4cb8b4aa6b0eb00478e2048fe1bb6641ec4e1661ba173d122c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dockyard-build/jig/releases/download/v0.4.0/jig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9d6033def56b585435fabaf9d2b1ca4f14b8f7a378dfbf1b4f13186c8ca66d47"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {
      "jig": [
        "j"
      ]
    },
    "aarch64-unknown-linux-gnu": {
      "jig": [
        "j"
      ]
    },
    "x86_64-apple-darwin": {
      "jig": [
        "j"
      ]
    },
    "x86_64-unknown-linux-gnu": {
      "jig": [
        "j"
      ]
    }
  }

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
