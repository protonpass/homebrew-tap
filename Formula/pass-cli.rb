class PassCli < Formula
  desc "Proton Pass CLI - Command-line interface for Proton Pass"
  homepage "https://proton.me/pass"
  version "2.8.1"
  license "GPL-3.0"

  on_macos do
    on_intel do
      url "https://proton.me/download/pass-cli/2.8.1/pass-cli-macos-x86_64"
      sha256 "c5961c822ea34aecc1d4a2443a3f905d4b7197a7196f4df00b75b24605b4b5ee"

      def install
        bin.install "pass-cli-macos-x86_64" => "pass-cli"
      end
    end

    on_arm do
      url "https://proton.me/download/pass-cli/2.8.1/pass-cli-macos-aarch64"
      sha256 "dd601161729ab9df322168da17da8e17d348a5cd8d4d681d938fe36a4dff938b"

      def install
        bin.install "pass-cli-macos-aarch64" => "pass-cli"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://proton.me/download/pass-cli/2.8.1/pass-cli-linux-x86_64"
      sha256 "d7589cee24326cb8cf839636e979afcfcbbe6518ac6c8d5d903ec613104b1bfe"

      def install
        bin.install "pass-cli-linux-x86_64" => "pass-cli"
      end
    end

    on_arm do
      url "https://proton.me/download/pass-cli/2.8.1/pass-cli-linux-aarch64"
      sha256 "b60f6c9dc65fe4a2ce3fab3b0cddf1832d902e3422d554f55549df4e1fe88a56"

      def install
        bin.install "pass-cli-linux-aarch64" => "pass-cli"
      end
    end
  end

  def caveats
    <<~EOS
      The Proton Pass CLI has been installed as 'pass-cli'.

      To get started:
        pass-cli login

      For help:
        pass-cli --help

      Documentation: https://protonpass.github.io/pass-cli/
    EOS
  end

  test do
    output = shell_output("#{bin}/pass-cli --version")
    assert_match(/Proton Pass CLI #{version}/, output)
  end
end
