# This file comes from scripts/homebrew-formula.sh in
# https://github.com/ai-haskell-compiler/aihc. Do not edit it.
class Aihc < Formula
  desc "Haskell compiler that AI models write"
  homepage "https://aihc.app/"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v0.3.1/aihc-0.3.1-apple-arm64.tar.gz"
      sha256 "73a4ae032ef8ccead16ff54e4047fb4a50bdd32b741595b0c2675ffbc3305060"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v0.3.1/aihc-0.3.1-linux-amd64.tar.gz"
      sha256 "74155a7822c7bdf05ee9711127cf0b06d0f07a9de1e9e7d05a88af0650105a3f"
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
