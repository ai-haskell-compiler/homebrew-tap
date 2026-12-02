# This file comes from scripts/homebrew-formula.sh in
# https://github.com/ai-haskell-compiler/aihc. Do not edit it.
class Aihc < Formula
  desc "Haskell compiler that AI models write"
  homepage "https://aihc.app/"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v0.3.3/aihc-0.3.3-apple-arm64.tar.gz"
      sha256 "e36bb0c098010c136a874eed57798e38a2c97e13862cd88e821b7362b8e028dc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v0.3.3/aihc-0.3.3-linux-amd64.tar.gz"
      sha256 "85cf3ffbf614427f9af6be1018ed4f65599917ac9bdf460b9287623ae1d90fbc"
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
