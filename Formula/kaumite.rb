class Kaumite < Formula
  desc "Generate Git commit messages locally with Apple Foundation Models"
  homepage "https://github.com/julien7518/kaumite"
  url "https://github.com/julien7518/kaumite/releases/download/v1.0.1/kaumite-v1.0.1-macos-arm64"
  sha256 "ea9d6d6b84e1054e007c75e3c00e778fe5198641a233423efa37771427dfd8ef"
  version "1.0.1"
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
