class Crewkit < Formula
  desc "Observability and governance for AI-assisted engineering teams"
  homepage "https://crewkit.io"
  version "0.9.41"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/karibew/crewkit-cli/releases/download/v0.9.41/crewkit-v0.9.41-aarch64-apple-darwin.tar.gz"
      sha256 "f72c13f01d6dc39e1ec60ef58f84f8edadb95b84deadbf5e7054dcc07fdffa1f"

      def install
        bin.install "crewkit"
        generate_completions_from_executable(bin/"crewkit", "completions")
      end
    end
    if Hardware::CPU.intel?
      odie "crewkit does not publish a macOS Intel (x86_64) build. Supported: Apple Silicon, Linux x64, and WSL."
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/karibew/crewkit-cli/releases/download/v0.9.41/crewkit-v0.9.41-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc22e3049c080848ea368d5e2ba9ad5667f7f2a01863fcd0b5e9a6c07dff0d0d"

      def install
        bin.install "crewkit"
        generate_completions_from_executable(bin/"crewkit", "completions")
      end
    end
  end

  test do
    assert_match "crewkit", shell_output("#{bin}/crewkit --version")
  end
end
