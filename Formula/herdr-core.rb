class HerdrCore < Formula
  desc "Terminal runtime for coding agents"
  homepage "https://github.com/herdrdev/herdr-core"
  version "0.1.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-macos-aarch64.tar.gz"
      sha256 "42627cb9328d181b80aaa82f64e4f404fd7df12f9f8c723269d7208d5ea76d09"
    end
    on_intel do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-macos-x86_64.tar.gz"
      sha256 "e0fb56a1ed6209bfff082ad78344e2b5847fbe3122db55df355d5bbb4c2a8e33"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-linux-aarch64.tar.gz"
      sha256 "7ea2d4a3ed1d5b8b93331f72666aabf6e219dc73c1791a84ab4ff4a6ef93483d"
    end
    on_intel do
      url "https://releases.herdr.dev/core/0.1.23/herdr-core-linux-x86_64.tar.gz"
      sha256 "c2779a183d8dae5183e08a3492b7fcb24e95d5da26386428365a884a9c02066d"
    end
  end

  def install
    if OS.mac?
      # The signed, notarized app bundle: macOS names it (not "herdr-core")
      # in notification and Local Network prompts.
      libexec.install "Herdr Core.app"
      bin.install_symlink libexec/"Herdr Core.app/Contents/MacOS/herdr-core"
    else
      bin.install "herdr-core"
    end
    bin.install_symlink "herdr-core" => "hc"
    prefix.install "THIRD-PARTY-NOTICES"
  end

  def caveats
    <<~EOS
      hc updates through Homebrew: `brew upgrade herdr-core`, then `hc server restart`
      to move a running core onto the new binary (running terminals are kept).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hc --version")
  end
end
