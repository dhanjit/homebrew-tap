class Moitumi < Formula
  desc "Personal cognitive assistant — graph-based knowledge system"
  homepage "https://github.com/dhanjit/moitumi"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/dhanjit/moitumi/releases/download/v#{version}/moitumi-#{version}-darwin-arm64.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/dhanjit/moitumi/releases/download/v#{version}/moitumi-#{version}-darwin-x86_64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dhanjit/moitumi/releases/download/v#{version}/moitumi-#{version}-linux-x86_64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  depends_on "tmux" => :recommended

  def install
    bin.install "bin/moitumi"
    bin.install "bin/moitumi-attach-agent"
    (libexec/"moitumi").install Dir["libexec/moitumi/*"]
    (lib/"moitumi").install Dir["lib/moitumi/*"]
    (share/"moitumi").install Dir["share/moitumi/*"] if Dir.exist?("share/moitumi")
  end

  def caveats
    <<~EOS
      Start moitumi:
        moitumi start
    EOS
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/moitumi --help")
  end
end
