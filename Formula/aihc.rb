# This file comes from scripts/homebrew-formula.sh in
# https://github.com/ai-haskell-compiler/aihc. Do not edit it.
class Aihc < Formula
  desc "Haskell compiler that AI models write"
  homepage "https://aihc.app/"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v1.4.1/aihc-1.4.1-apple-arm64.gz"
      sha256 "0693b06c38ff677b999eb3a8a6f4a53228b2b2376d28dec7de34fe4159a28964"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v1.4.1/aihc-1.4.1-linux-amd64.gz"
      sha256 "a96c0081cfac0177bc41b5e3179ff2eadf53f736da6b46ebc97f880994df762d"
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
