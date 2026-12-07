class Prismalens < Formula
  desc "Investigates a firing alert with your coding agent and returns ordered evidence"
  homepage "https://prismalens.io"
  version "0.5.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.11/prismalens-0.5.11-darwin-arm64.tar.gz"
      sha256 "cdc360cafcb5aff16bbfe75692e7d4f1661972d643e3de977943e9f2457e3c36"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.11/prismalens-0.5.11-darwin-x64.tar.gz"
      sha256 "aa09da18c7a81f87fd2d05690c91e1d8d74315efe3b0d8669e956cb03d11dcf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.11/prismalens-0.5.11-linux-arm64.tar.gz"
      sha256 "a65054fae7a7e3aa4f448b27730d7c283f2a84c439a61a76fb5a7c7b0f12a16b"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.11/prismalens-0.5.11-linux-x64.tar.gz"
      sha256 "387886fedf54d26ed7323698125b016e0e5fbff300e6569fa66df2b07c58d3b1"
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
