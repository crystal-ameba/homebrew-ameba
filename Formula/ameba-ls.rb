class AmebaLs < Formula
  desc "Language Server for Ameba - a static code analysis tool for Crystal"
  homepage "https://github.com/crystal-ameba/ameba-ls"

  url "https://github.com/crystal-ameba/ameba-ls/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "962a7e85503df2948b36672a3bfd0bc28fb947bd6d71d451060952039c928f8a"

  license "MIT"
  head "https://github.com/crystal-ameba/ameba-ls.git", branch: "master"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "crystal" => :build

  def install
    system "make"

    bin.install "bin/ameba-ls"

    ohai "Thanks for using Ameba. Happy linting 🐞"
  end

  test do
    assert_match(/(\d+)\.(\d+)\.(\d+)/, shell_output("#{bin}/ameba-ls --version"))
  end
end
