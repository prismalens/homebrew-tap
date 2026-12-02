cask "prismalens-app" do
  version "0.5.8"
  sha256 "e7a118abd5e6474b97f719e1704e9a44d54d92cc20128bdcf7f594c6df7b9d48"

  url "https://github.com/prismalens/prismalens/releases/download/v0.5.8/PrismaLens-macOS-ARM64-unsigned.zip"
  name "PrismaLens"
  desc "Desktop app for PrismaLens: investigates a firing alert with your coding agent"
  homepage "https://prismalens.io"

  depends_on arch: :arm64

  app "mac-arm64/PrismaLens.app"

  zap trash: "~/Library/Application Support/PrismaLens"

  caveats <<~EOS
    PrismaLens isn't notarized yet, so macOS blocks its first open.
    Open System Settings > Privacy & Security and click Open Anyway.
    A Mac whose administrator turned that override off can't open it; use pl up in a browser.
    The pl command is a separate formula: brew install prismalens/tap/prismalens
  EOS
end
