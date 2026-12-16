# This file comes from scripts/homebrew-formula.sh in
# https://github.com/ai-haskell-compiler/aihc. Do not edit it.
class Aihc < Formula
  desc "Haskell compiler that AI models write"
  homepage "https://aihc.app/"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v1.0.1/aihc-1.0.1-apple-arm64.gz"
      sha256 "2272c7474e54f1eed8ab0ab1b059755c120aef5ce19553907361d1259a3901cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ai-haskell-compiler/aihc/releases/download/v1.0.1/aihc-1.0.1-linux-amd64.gz"
      sha256 "c4fec91030d26687ad2047333910b7aadd802ab433e3f877f18daf970bc77a4d"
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
