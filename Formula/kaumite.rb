class Kaumite < Formula
  desc "Generate Git commit messages locally with Apple Foundation Models"
  homepage "https://github.com/julien7518/kaumite"
  url "https://github.com/julien7518/kaumite/releases/download/v1.0.3/kaumite-v1.0.3-macos-arm64"
  sha256 "c1f1076095f49be9393182ce009d0bb373f2fac90ba8f9706967f2c2d0fca129"
  version "1.0.3"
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
