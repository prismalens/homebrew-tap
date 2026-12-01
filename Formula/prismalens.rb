class Prismalens < Formula
  desc "Investigates a firing alert with your coding agent and returns ordered evidence"
  homepage "https://prismalens.io"
  version "0.5.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.7/prismalens-0.5.7-darwin-arm64.tar.gz"
      sha256 "b3a29b92e0467038ae3d7ab311f69952b7f3f041c454aecac37aff80ab88e898"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.7/prismalens-0.5.7-darwin-x64.tar.gz"
      sha256 "7eb800c7d22b448ac441ee880078659c88fbd4aec4a3a4d7918b9147479fe89c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.7/prismalens-0.5.7-linux-arm64.tar.gz"
      sha256 "6875f4cf64f5e7238e2c3c1222705f36af7bde2f235b32bbadd648c7a6e14f47"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.7/prismalens-0.5.7-linux-x64.tar.gz"
      sha256 "da3a146e800b4666b2e49463e81d6e820717cc9a8c509d8a7dc8d59b87090c12"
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
