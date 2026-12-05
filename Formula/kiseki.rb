# typed: false
# frozen_string_literal: true

class Kiseki < Formula
  desc "Universal anime-aesthetic terminal theming engine (Rust single binary)"
  homepage "https://kisekiterm.dev"
  version "2.1.0-beta.2"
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
      url "https://kisekiterm.dev/releases/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-aarch64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-aarch64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-aarch64-apple-darwin.tar.gz"
      sha256 "6d5946cc8bee18057e6a093b1cc524a144e7266d300c8fbcef95a554f913946d"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-x86_64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-x86_64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-x86_64-apple-darwin.tar.gz"
      sha256 "92da0e94ec670d4c14937f862c42b953173e90eb9554fa92cf75cb563f01808e"
    end
  end

  on_linux do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "08952f94b929affcaec2cadc5297003cf894a2b0e802ddd50ea67b592b98a653"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0-beta.2/kiseki-v2.1.0-beta.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c565c3dea131e3b3256f1e38638254a30172fa084dc58c2b5c23bb0a31e3bbc"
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
