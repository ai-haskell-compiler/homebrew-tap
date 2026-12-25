# This file comes from scripts/homebrew-formula.sh in
# https://github.com/ai-haskell-compiler/aihc. Do not edit it.
class Aihc < Formula
  desc "Haskell compiler that AI models write"
  homepage "https://aihc.app/"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v1.2.0/aihc-1.2.0-apple-arm64.gz"
      sha256 "f6e0972a0bc5aae27cea1f0e6babd543e1d85e7a0b4c19ceff04e5c131bfd252"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v1.2.0/aihc-1.2.0-linux-amd64.gz"
      sha256 "ceac5e64e7897b7a91f7ffd5c4597095c80df4883d8b70d5004d2c61073abde6"
    end
  end

  # Homebrew uncompresses the .gz file to a file with the same name
  # without .gz. gzip does not keep the mode of the executable.
  def install
    target = OS.mac? ? "apple-arm64" : "linux-amd64"
    bin.install "aihc-#{version}-#{target}" => "aihc"
    chmod 0755, bin/"aihc"
  end

  def caveats
    on_linux do
      <<~EOS
        aihc runs clang to compile and link. Install clang, binutils and the
        C library headers with the package manager of your system.
      EOS
    end
  end

  test do
    (testpath/"Main.hs").write <<~HASKELL
      main :: IO ()
      main = putStrLn "Hello from aihc"
    HASKELL
    system bin/"aihc", "build", "Main.hs", "-o", "hello"
    assert_equal "Hello from aihc\n", shell_output("./hello")
  end
end
