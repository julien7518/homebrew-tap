class Kaumite < Formula
  desc "Generate Git commit messages locally with Apple Foundation Models"
  homepage "https://github.com/julien7518/kaumite"
  url "https://github.com/julien7518/kaumite/releases/download/v1.0.0/kaumite-v1.0.0-macos-arm64"
  sha256 "103fe1217bdb24ddbcfc1d2c6537b508126e59bfe55ab241b9dbd6ec6d5c1b12"
  version "1.0.0"
  license "MIT"

  depends_on macos: :tahoe
  depends_on arch: :arm64

  def install
    bin.install "kaumite-v#{version}-macos-arm64" => "kaumite"
  end

  test do
    assert_match version, shell_output("#{bin}/kaumite --version")
  end
end
