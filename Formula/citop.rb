class Citop < Formula
  desc "Temporally oriented terminal monitor for CI pipelines"
  homepage "https://github.com/benngarcia/citop"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/benngarcia/citop/releases/download/v0.2.0/citop_0.2.0_darwin_arm64.tar.gz"
      sha256 "706154c0715946cd0095e979a3b4182d92ed767401e39b42f96f3fad27f2bfb7"
    else
      url "https://github.com/benngarcia/citop/releases/download/v0.2.0/citop_0.2.0_darwin_amd64.tar.gz"
      sha256 "37d0dfdbe690ffe60f620aeeb9b07216d885490be3470dc4f77a36080f5606dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/benngarcia/citop/releases/download/v0.2.0/citop_0.2.0_linux_arm64.tar.gz"
      sha256 "0dc7550fa4f9c8dc179cb60a988d46d19e7503fd7155990d44aa668ad9e8d0fe"
    else
      url "https://github.com/benngarcia/citop/releases/download/v0.2.0/citop_0.2.0_linux_amd64.tar.gz"
      sha256 "e3e49c0d52eb221de03923699438f429e595df2676f1fb1fd18eb53d2798f033"
    end
  end

  def install
    bin.install "citop"
  end

  test do
    assert_match "citop 0.2.0", shell_output("#{bin}/citop --version")
  end
end
