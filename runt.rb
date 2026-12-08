VERSION = '0.4.1'
X86_64_SHA = 'dfa953ae246d395060b24c78c4e08398647c5405404938e9c83f02e4c74d9721'
AARCH64_SHA = '09e4edb935d08e15436c66272b93a35be8c468b863ef8db48f3025e3c78d71ea'


class Runt < Formula
  desc "runt - a simple polyglot task runner"
  homepage "https://github.com/jharrilim/runt"
  license "MIT"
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
