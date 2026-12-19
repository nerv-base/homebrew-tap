# typed: false
# frozen_string_literal: true

class Kiseki < Formula
  desc "Universal anime-aesthetic terminal theming engine (Rust single binary)"
  homepage "https://kisekiterm.dev"
  version "2.1.1"
  license "MIT"

  depends_on "oh-my-posh"
  depends_on "fastfetch"
  depends_on "eza"
  depends_on "bat"
  depends_on "fzf"
  depends_on "zoxide"
  depends_on "zsh-syntax-highlighting"
  depends_on "zsh-autosuggestions"

  on_macos do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.1.1/kiseki-v2.1.1-aarch64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.1/kiseki-v2.1.1-aarch64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.1/kiseki-v2.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "e2e4eaa0ab1e38763020c091b5da3281e033eb13170de10f1d07e8f0dbd84167"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.1/kiseki-v2.1.1-x86_64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.1/kiseki-v2.1.1-x86_64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.1/kiseki-v2.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "34d18b173f9ef0f7115c7f60a3c66083b950c8f6e7a7913777377acf23f70a6c"
    end
  end

  on_linux do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.1.1/kiseki-v2.1.1-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.1/kiseki-v2.1.1-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.1/kiseki-v2.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2c602f397c21066c14ca7d5a37dab4146bb0194d9897eef93af5cfd3ddef9208"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.1/kiseki-v2.1.1-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.1/kiseki-v2.1.1-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.1/kiseki-v2.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6965f57508ff6c7ca0320d66c52c20ff512a74b3185bcf6407fcbca2645e571"
    end
  end

  def install
    bin.install "kiseki"
    pkgshare.install "NOTICE", "LICENSE.zsh-syntax-highlighting", "LICENSE.zsh-autosuggestions"
    generate_completions_from_executable(bin/"kiseki", "completions")
  end

  def caveats
    <<~EOS
      Install the four core font families for your user:
        kiseki deps install --only-fonts
      Run the interactive setup wizard to attach Kiseki to your terminal and shell:
        kiseki init
    EOS
  end

  test do
    assert_match "kiseki", shell_output("#{bin}/kiseki --version")
  end
end
