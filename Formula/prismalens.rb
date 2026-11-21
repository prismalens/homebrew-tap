class Prismalens < Formula
  desc "Investigates a firing alert with your coding agent and returns ordered evidence"
  homepage "https://prismalens.io"
  version "0.5.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.6/prismalens-0.5.6-darwin-arm64.tar.gz"
      sha256 "76919001307784f1ce78d18b20200b6f111f04b50a7d1db0095678a0c7305dc8"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.6/prismalens-0.5.6-darwin-x64.tar.gz"
      sha256 "9f07cfcd0e28fe082505e2a0aaaa277f654f226362072c9a32b7764fa974a737"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.6/prismalens-0.5.6-linux-arm64.tar.gz"
      sha256 "26069d2b028c6ee45d5714eb0204852fd8c57131ed843777788ecd4fc646f371"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.6/prismalens-0.5.6-linux-x64.tar.gz"
      sha256 "bb987bd2f698796581d2702a8f520eb4d65c1ea42958507bbd2c60d311e9c55a"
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
