class Prismalens < Formula
  desc "Investigates a firing alert with your coding agent and returns ordered evidence"
  homepage "https://prismalens.io"
  version "0.5.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.9/prismalens-0.5.9-darwin-arm64.tar.gz"
      sha256 "585a85f7b000c7672b8d6e0ea9a195b1209242638cc3433e36a3b9d27d903c25"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.9/prismalens-0.5.9-darwin-x64.tar.gz"
      sha256 "0ab5dbc3a22612790c8acd4134e1acc92309c20bd0e52e4bc95d9e1ae06b7174"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.9/prismalens-0.5.9-linux-arm64.tar.gz"
      sha256 "5d5b8eaa12c653a8604a4637bacfc2fe85a6d97041f9d6f1512a524dec57ae82"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.9/prismalens-0.5.9-linux-x64.tar.gz"
      sha256 "65c89ecc91056216710c97da4fca0a9b76bd19d3c3080f5a191f55d34ac6b95d"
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
