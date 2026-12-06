class Prismalens < Formula
  desc "Investigates a firing alert with your coding agent and returns ordered evidence"
  homepage "https://prismalens.io"
  version "0.5.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.10/prismalens-0.5.10-darwin-arm64.tar.gz"
      sha256 "4ed665c6fe3b9676665143dac9bdf46aa8cd4638df14a28e8fb1d7f0a0379b08"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.10/prismalens-0.5.10-darwin-x64.tar.gz"
      sha256 "7fe827c32c5a3f5d63042599ad6563cce4c8bb12b83288be75900db59e21f3aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.10/prismalens-0.5.10-linux-arm64.tar.gz"
      sha256 "77fb01d7aba92af52dd4070f6049b472cf650f4b50131ecb91f54ddffb11046f"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.10/prismalens-0.5.10-linux-x64.tar.gz"
      sha256 "d07807e9d5788dd9df219337947e4076ad34f6c0f5f805a6998dd14ecf0436f1"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/pl", libexec/"bin/prismalens"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pl --version")
  end
end
