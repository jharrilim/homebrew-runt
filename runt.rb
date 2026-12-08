VERSION = '0.3.0'
X86_64_SHA = '1cebac600d77a2f56aab10b8869b81c97212dedaa9a86ca39ec5d8506698ca22'
AARCH64_SHA = 'c325ba9a20e2a81f7422c9d9721b03870df1e93e01594a928485a7b599488a33'


class Runt < Formula
  desc "runt - a simple polyglot task runner"
  homepage "https://github.com/jharrilim/runt"
  version VERSION

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/jharrilim/runt/releases/download/v#{VERSION}/runt-v#{VERSION}-x86_64-apple-darwin.tar.gz"
      sha256 X86_64_SHA
    else
      url "https://github.com/jharrilim/runt/releases/download/v#{VERSION}/runt-v#{VERSION}-aarch64-apple-darwin.tar.gz"
      sha256 AARCH64_SHA
    end
  end

  def install
    bin.install "runt"
  end

  test do
    system bin / "runt", "--version"
  end
end
