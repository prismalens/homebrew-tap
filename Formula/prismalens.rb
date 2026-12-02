class Prismalens < Formula
  desc "Investigates a firing alert with your coding agent and returns ordered evidence"
  homepage "https://prismalens.io"
  version "0.5.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.8/prismalens-0.5.8-darwin-arm64.tar.gz"
      sha256 "780c01155bcc14e5d3cadb17fd47b48f7458cb12af642c496d47bf22c10bafc9"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.8/prismalens-0.5.8-darwin-x64.tar.gz"
      sha256 "ff2daf1873638a6acb2bdbef95d1ef57c586be5bbe365dc0b75f878c52414c75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.8/prismalens-0.5.8-linux-arm64.tar.gz"
      sha256 "d629a8c1c8c75720b18cb5404c7297755459683cb6b3e6d648109023e8daec4f"
    end
    on_intel do
      url "https://github.com/prismalens/prismalens/releases/download/v0.5.8/prismalens-0.5.8-linux-x64.tar.gz"
      sha256 "2d69e6406f9b41738c9d6a76751530297e45f6c12a637a31f670dc9f605e92ed"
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
