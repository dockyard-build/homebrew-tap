class Jig < Formula
  desc "jig: run your dev life from the terminal"
  homepage "https://github.com/sneddonisaac/jig"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.3.0/jig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "e5e319855190a5be2ff8cf689140cf4de9a4a2ad3e0446b24f04ded46d174d2f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.3.0/jig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "d0808dc4650f600dc28027c25f2895059a0b971a2410564ce4001322bc8f91c0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.3.0/jig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4983c96a547fbd76eb68fc7f44f904b9f4bf646e5afb38b35acb7cbaaa6bdc59"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sneddonisaac/jig/releases/download/v0.3.0/jig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b82e9499a46e311a7b0ad6d5b5e91c76be89d6a6244692dc744ab0371efcc346"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {
      jig: [
        "j",
      ],
    },
    "aarch64-unknown-linux-gnu": {
      jig: [
        "j",
      ],
    },
    "x86_64-apple-darwin":       {
      jig: [
        "j",
      ],
    },
    "x86_64-unknown-linux-gnu":  {
      jig: [
        "j",
      ],
    },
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
