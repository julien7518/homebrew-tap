class Kaumite < Formula
  desc "Generate Git commit messages locally with Apple Foundation Models"
  homepage "https://github.com/julien7518/kaumite"
  url "https://github.com/julien7518/kaumite/releases/download/v1.0.2/kaumite-v1.0.2-macos-arm64"
  sha256 "3203447f7cd3b70b9e3732e7eeeeeca41f0bef31a330d8ed7e5ccff4d7092b26"
  version "1.0.2"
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
