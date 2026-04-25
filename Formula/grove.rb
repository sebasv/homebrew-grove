class Grove < Formula
  desc "TUI for cultivating git repos, worktrees, and the work inside them"
  homepage "https://github.com/sebasv/grove"
  version "1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sebasv/grove/releases/download/v1.0/grove-aarch64-apple-darwin.tar.gz"
      sha256 "8db049b75b1d5fe9e4c559c069e44173628628bca888b0013c0f233ed1453594"
    end
    on_intel do
      url "https://github.com/sebasv/grove/releases/download/v1.0/grove-x86_64-apple-darwin.tar.gz"
      sha256 "d7dcd029abed7eeb9882c2f112a41083806c5cf64b3c798ebbd364c7a479e359"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sebasv/grove/releases/download/v1.0/grove-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e663bac797ca348294be058da4ccbadc134388a208c1c2277eddedd2558c9ef"
    end
    on_intel do
      url "https://github.com/sebasv/grove/releases/download/v1.0/grove-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64d36e42c979ac7b5b8c0f5de2ded745674d3ff184aac681ffb0b9f86c5350f0"
    end
  end

  def install
    bin.install "grove"
  end

  test do
    assert_match "grove", shell_output("#{bin}/grove --version")
  end
end
