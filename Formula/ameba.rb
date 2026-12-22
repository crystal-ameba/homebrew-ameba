class Ameba < Formula
  desc "Static code analysis tool for Crystal"
  homepage "https://github.com/crystal-ameba/ameba"

  url "https://github.com/crystal-ameba/ameba/archive/refs/tags/v1.7.1.tar.gz"
  sha256 "fef299681b56c24b49af3923b32c31770b06ec81b2fc61940f287c263e5f3656"

  license "MIT"
  head "https://github.com/crystal-ameba/ameba.git", branch: "master"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "crystal" => :build

  def install
    ENV["CRFLAGS"] = "--release"

    system "make"

    bin.install "bin/ameba"

    ohai "Thanks for using Ameba. Happy linting 🐞"
  end

  test do
    assert_match(/(\d+)\.(\d+)\.(\d+)/, shell_output("#{bin}/ameba --version"))
  end
end
