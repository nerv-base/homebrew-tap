# typed: false
# frozen_string_literal: true

class Kiseki < Formula
  desc "Universal anime-aesthetic terminal theming engine (Rust single binary)"
  homepage "https://kisekiterm.dev"
  version "2.1.2"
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
      url "https://kisekiterm.dev/releases/v2.1.2/kiseki-v2.1.2-aarch64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.2/kiseki-v2.1.2-aarch64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.2/kiseki-v2.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "67f153dce68d89b34740194d79bd7a1494474bb215434b56e2da81b12aa92f2a"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.2/kiseki-v2.1.2-x86_64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.2/kiseki-v2.1.2-x86_64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.2/kiseki-v2.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "6cf226e6a49162b38b6e2ea8cd88c8da7d156c7f5584d816cd52e2ede684c7ae"
    end
  end

  on_linux do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.1.2/kiseki-v2.1.2-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.2/kiseki-v2.1.2-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.2/kiseki-v2.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb6b2d342029b91ef0c9df67529b7270b30188d59337fb089dbc9e0b1b5ce36f"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.1.2/kiseki-v2.1.2-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.1.2/kiseki-v2.1.2-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.1.2/kiseki-v2.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10c024dc2b1add6cd7f4b3192716136977890d63b14a7dde19cdaf0d4cff22bf"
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
