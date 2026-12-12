# This file comes from scripts/homebrew-formula.sh in
# https://github.com/ai-haskell-compiler/aihc. Do not edit it.
class Aihc < Formula
  desc "Haskell compiler that AI models write"
  homepage "https://aihc.app/"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v0.3.7/aihc-0.3.7-apple-arm64.gz"
      sha256 "2ee4a02b8fdecdca11d89935d97b69d1b4c5047440a10597bc1c9f92f5d0fe20"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v0.3.7/aihc-0.3.7-linux-amd64.gz"
      sha256 "84723537264255cfde91e7cd1ab3dda6e4d2fd8271389d888b20c19cf85d909b"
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
