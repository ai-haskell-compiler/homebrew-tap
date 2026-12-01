# This file comes from scripts/homebrew-formula.sh in
# https://github.com/ai-haskell-compiler/aihc. Do not edit it.
class Aihc < Formula
  desc "Haskell compiler that AI models write"
  homepage "https://aihc.app/"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v0.3.2/aihc-0.3.2-apple-arm64.tar.gz"
      sha256 "7eaeb2472ffde25982f2424f2b13613cc371cec7740bc2b6109f2087045c8c52"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v0.3.2/aihc-0.3.2-linux-amd64.tar.gz"
      sha256 "401f9dd3a61ea9a14ecd05e97a0adac04093f7a3d2c0cd1791b9a1b226d60e07"
    end
  end

  def install
    bin.install "aihc"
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
