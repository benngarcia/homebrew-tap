class Citop < Formula
  desc "Temporally oriented terminal monitor for CI pipelines"
  homepage "https://github.com/benngarcia/citop"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/benngarcia/citop/releases/download/v0.1.0/citop_0.1.0_darwin_arm64.tar.gz"
      sha256 "0e2d53e27cdd77a9bbfa0ebc1107529234d0eb6acf521f69bc7bd2e49bd2c7a6"
    else
      url "https://github.com/benngarcia/citop/releases/download/v0.1.0/citop_0.1.0_darwin_amd64.tar.gz"
      sha256 "3d0c6b8234527ba00382a79639834bb718045e922574479e4447c46029864bb2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/benngarcia/citop/releases/download/v0.1.0/citop_0.1.0_linux_arm64.tar.gz"
      sha256 "3a79fc54636186c48ef464c508cb3224cc8abf5766324314f559aa9d117206ac"
    else
      url "https://github.com/benngarcia/citop/releases/download/v0.1.0/citop_0.1.0_linux_amd64.tar.gz"
      sha256 "f93c5c18b1505ac4ff7e915f95dc39b8786c50642aabb11909fe89034df0fdd9"
    end
  end

  def install
    bin.install "citop"
  end

  test do
    assert_match "citop 0.1.0", shell_output("#{bin}/citop --version")
  end
end
