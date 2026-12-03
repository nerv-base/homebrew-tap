# typed: false
# frozen_string_literal: true

class Kiseki < Formula
  desc "Universal anime-aesthetic terminal theming engine (Rust single binary)"
  homepage "https://kisekiterm.dev"
  version "2.1.0-beta.1"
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
      url "https://kisekiterm.dev/releases/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-aarch64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-aarch64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-aarch64-apple-darwin.tar.gz"
      sha256 "aae9dadf41444785d92b39b656d3375e553bec6443ca4970f9a6cc58bf6055d5"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-x86_64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-x86_64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-x86_64-apple-darwin.tar.gz"
      sha256 "59ef8fb0435bba9d6cc8201d0a323e21398b2272381ac322914f9b84e8fabf1d"
    end
  end

  on_linux do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ba48f32fe3b7451393ff635dbc804ddab5aed6d15e3c07d967acedd1434739dc"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.0-beta.1/kiseki-v2.1.0-beta.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cf0b0a4a30689c036fdeeeca863edc205c724e8e488bdd95b506a79937d523e0"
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
