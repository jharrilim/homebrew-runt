VERSION = '0.4.0'
X86_64_SHA = 'fd2539e1c8138615b93f8077cb2a33847fb08c414919f542bb10cb48a0da5693'
AARCH64_SHA = '93702410c7429c2aa49d5716c03370b186b8495e1125bec5903b1a6516b12fea'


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
