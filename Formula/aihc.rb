# This file comes from scripts/homebrew-formula.sh in
# https://github.com/ai-haskell-compiler/aihc. Do not edit it.
class Aihc < Formula
  desc "Haskell compiler that AI models write"
  homepage "https://aihc.app/"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v1.0.2/aihc-1.0.2-apple-arm64.gz"
      sha256 "510e276b267dd007dac615e4fcb7c8144fd562c268ce73c0a408dbae605967f3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v1.0.2/aihc-1.0.2-linux-amd64.gz"
      sha256 "1da5f04a98d4183ee9c6cc1dbd7f08cbb250b567d6e2b3920903b4ecc37b8d81"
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
