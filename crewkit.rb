class Crewkit < Formula
  desc "Observability and governance for AI-assisted engineering teams"
  homepage "https://crewkit.io"
  version "0.9.51"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/karibew/crewkit-cli/releases/download/v0.9.51/crewkit-v0.9.51-aarch64-apple-darwin.tar.gz"
      sha256 "f116b6a0da9019e20fdf165bd48d7994a9dc0a00bb644ec0a2e184e6445a3aa0"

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
      url "https://github.com/karibew/crewkit-cli/releases/download/v0.9.51/crewkit-v0.9.51-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff05ce102c238c4c1d6dfdf0c4a2bc2c5ecb6d474b256613c8595a3dd49aae2a"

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
