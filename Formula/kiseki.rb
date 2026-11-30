# typed: false
# frozen_string_literal: true

class Kiseki < Formula
  desc "Universal anime-aesthetic terminal theming engine (Rust single binary)"
  homepage "https://kisekiterm.dev"
  version "2.0.0"
  license "MIT"

  depends_on "oh-my-posh"
  depends_on "fastfetch"
  depends_on "zsh-syntax-highlighting"
  depends_on "zsh-autosuggestions"

  on_macos do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.0.0/kiseki-v2.0.0-aarch64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.0.0/kiseki-v2.0.0-aarch64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.0.0/kiseki-v2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "86f385e829284b9c12054a3ad62ad7b61800b790c7dc5c409b969ad990a5564a"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.0.0/kiseki-v2.0.0-x86_64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.0.0/kiseki-v2.0.0-x86_64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.0.0/kiseki-v2.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "7a5121740c91fd173de747e6a0f7f82e3630815042b5f43317a6013bceb0e9da"
    end
  end

  on_linux do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.0.0/kiseki-v2.0.0-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.0.0/kiseki-v2.0.0-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.0.0/kiseki-v2.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c24d47c7b72e367c49ca1bc7ee977a98516fc98fb11e35cae5795bfcfb403fd2"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.0.0/kiseki-v2.0.0-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.0.0/kiseki-v2.0.0-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.0.0/kiseki-v2.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8220c0f1f2592cee28667c77343e55cc0db2762ac62d28b715e50c4811dec9d4"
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
