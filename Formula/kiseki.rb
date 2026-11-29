# typed: false
# frozen_string_literal: true

class Kiseki < Formula
  desc "Universal anime-aesthetic terminal theming engine (Rust single binary)"
  homepage "https://kisekiterm.dev"
  version "2.0.0-beta.5"
  license "MIT"

  depends_on "oh-my-posh"
  depends_on "fastfetch"
  depends_on "zsh-syntax-highlighting"
  depends_on "zsh-autosuggestions"

  on_macos do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-aarch64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-aarch64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-aarch64-apple-darwin.tar.gz"
      sha256 "1eda258095f8e40c19e941d59266fc901d88102ba3690caf08bdff987b59b0aa"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-x86_64-apple-darwin.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-x86_64-apple-darwin.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-x86_64-apple-darwin.tar.gz"
      sha256 "3df0d076a50c00ace599ef65bfa4802d5f39a1e88f37ecb113a67eadd7f5aa76"
    end
  end

  on_linux do
    on_arm do
      url "https://kisekiterm.dev/releases/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b100a191fde861f3f85e87c76bbd4dec92a422304f633398b8a06a27ba9e6f8"
    end

    on_intel do
      url "https://kisekiterm.dev/releases/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://kiseki-dl.nerv-base.com/releases/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/nerv-base/kiseki-terminal/releases/download/v2.0.0-beta.5/kiseki-v2.0.0-beta.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "617d88573767fb12ac04b3aa971301d257f9fc89848e6705462d078b29294b00"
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
