# typed: false
# frozen_string_literal: true

class Kiseki < Formula
  desc "Universal anime-aesthetic terminal theming engine (Rust single binary)"
  homepage "https://kisekiterm.dev"
  version "2.1.0"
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
      url "https://kisekiterm.dev/releases/v2.1.0/kiseki-v2.1.0-aarch64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0/kiseki-v2.1.0-aarch64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0/kiseki-v2.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ded0aa864fca119f849d41076ab0a0d428ffc794bbc518796468278330bf2e18"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.0/kiseki-v2.1.0-x86_64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0/kiseki-v2.1.0-x86_64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0/kiseki-v2.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "bb537ac805003bfcb125730f47cd8a46bfbab76b81175ee84dcba856d38e2d7b"
    end
  end

  on_linux do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.1.0/kiseki-v2.1.0-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0/kiseki-v2.1.0-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0/kiseki-v2.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e486f6b2edd00be9010cd5fa3faae58969780a6a2fe9786c785b38ea846cf1d9"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.0/kiseki-v2.1.0-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0/kiseki-v2.1.0-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0/kiseki-v2.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f2ab086b69934a98db1a5c2711cd970102de165c84401c2f4cc4a648aaa76695"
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
