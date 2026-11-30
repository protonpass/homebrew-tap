class PassCli < Formula
  desc "Proton Pass CLI - Command-line interface for Proton Pass"
  homepage "https://proton.me/pass"
  version "2.8.0"
  license "GPL-3.0"

  on_macos do
    on_intel do
      url "https://proton.me/download/pass-cli/2.8.0/pass-cli-macos-x86_64"
      sha256 "fa1b772a7368ace9299681dc1f58117c7396f2a3868add59dace77089ad72dc2"

      def install
        bin.install "pass-cli-macos-x86_64" => "pass-cli"
      end
    end

    on_arm do
      url "https://proton.me/download/pass-cli/2.8.0/pass-cli-macos-aarch64"
      sha256 "f3eb26e5c9d76a737dc239921378f2f6220c82c2950589aedee79653d6b6d5b8"

      def install
        bin.install "pass-cli-macos-aarch64" => "pass-cli"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://proton.me/download/pass-cli/2.8.0/pass-cli-linux-x86_64"
      sha256 "8219088a3cb3ec75f2e3001aff18b92939b0f5f957603109c65c09910f4cd0a6"

      def install
        bin.install "pass-cli-linux-x86_64" => "pass-cli"
      end
    end

    on_arm do
      url "https://proton.me/download/pass-cli/2.8.0/pass-cli-linux-aarch64"
      sha256 "f58e879d9c5d8dae2357958e8184c2b3c462b8cdae3828a44c30294947d169ca"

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
